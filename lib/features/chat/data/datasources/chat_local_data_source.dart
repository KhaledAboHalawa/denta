import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';

import '../models/chat_message_model.dart';

/// The copy of the conversations kept on the device (sqflite): it is what
/// the chat shows while offline and it is the outbox. A message in the
/// outbox is simply one of mine with the status `pending`.
@lazySingleton
class ChatLocalDataSource {
  static const _table = 'messages';

  /// Only the latest messages of a case are kept and shown.
  static const _keptPerCase = 200;

  Future<Database>? _opening;

  Future<Database> get _db => _opening ??= _open();

  Future<Database> _open() async {
    final dir = await getDatabasesPath();
    return openDatabase(
      '$dir/denta_chat.db',
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
CREATE TABLE $_table (
  client_id TEXT PRIMARY KEY,
  case_id TEXT NOT NULL,
  id TEXT,
  text TEXT NOT NULL,
  attachment TEXT,
  sent_at INTEGER NOT NULL,
  is_mine INTEGER NOT NULL,
  status TEXT NOT NULL
)''');
        await db.execute(
          'CREATE INDEX idx_messages_case ON $_table (case_id, sent_at)',
        );
      },
    );
  }

  /// Oldest first.
  Future<List<ChatMessageModel>> getMessages(String caseId) async {
    final db = await _db;
    final rows = await db.query(
      _table,
      where: 'case_id = ?',
      whereArgs: [caseId],
      orderBy: 'sent_at DESC',
      limit: _keptPerCase,
    );
    return rows.reversed.map(ChatMessageModel.fromMap).toList();
  }

  /// The outbox, oldest first.
  Future<List<ChatMessageModel>> getPending(String caseId) async {
    final db = await _db;
    final rows = await db.query(
      _table,
      where: 'case_id = ? AND is_mine = 1 AND status = ?',
      whereArgs: [caseId, MessageStatus.pending.name],
      orderBy: 'sent_at ASC',
    );
    return rows.map(ChatMessageModel.fromMap).toList();
  }

  Future<void> upsert(String caseId, List<ChatMessageModel> messages) async {
    if (messages.isEmpty) return;
    final db = await _db;
    final batch = db.batch();
    for (final message in messages) {
      batch.insert(
        _table,
        message.toMap(caseId),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  /// The server accepted the message: keep its id, and a message that was
  /// waiting becomes `sent`.
  Future<void> ack(String clientId, String id) async {
    final db = await _db;
    await db.rawUpdate(
      'UPDATE $_table SET id = ?, status = CASE WHEN status IN (?, ?) '
      'THEN ? ELSE status END WHERE client_id = ?',
      [
        id,
        MessageStatus.pending.name,
        MessageStatus.failed.name,
        MessageStatus.sent.name,
        clientId,
      ],
    );
  }

  /// Moves the messages forward to [status]; one already further along is
  /// left as it is.
  Future<void> raiseStatus(List<String> clientIds, MessageStatus status) async {
    if (clientIds.isEmpty) return;
    final lower = MessageStatus.values
        .where((s) => s != status && s.furthestWith(status) == status)
        .map((s) => s.name)
        .toList();
    final db = await _db;
    await db.rawUpdate(
      'UPDATE $_table SET status = ? '
      'WHERE client_id IN (${_marks(clientIds.length)}) '
      'AND status IN (${_marks(lower.length)})',
      [status.name, ...clientIds, ...lower],
    );
  }

  String _marks(int count) => List.filled(count, '?').join(',');
}
