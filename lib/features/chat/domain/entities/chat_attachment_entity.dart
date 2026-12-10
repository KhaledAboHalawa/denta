import 'package:equatable/equatable.dart';

enum ChatAttachmentType { image, document }

class ChatAttachmentEntity extends Equatable {
  const ChatAttachmentEntity({
    required this.type,
    required this.name,
    required this.sizeBytes,
    this.url,
    this.localPath,
  });

  final ChatAttachmentType type;
  final String name;
  final int sizeBytes;

  /// Where the server keeps it. Null until the upload finished.
  final String? url;

  /// The copy on this device. Null for attachments sent by the other person.
  final String? localPath;

  bool get isUploaded => url != null;

  ChatAttachmentEntity copyWith({String? url, String? localPath}) {
    return ChatAttachmentEntity(
      type: type,
      name: name,
      sizeBytes: sizeBytes,
      url: url ?? this.url,
      localPath: localPath ?? this.localPath,
    );
  }

  @override
  List<Object?> get props => [type, name, sizeBytes, url, localPath];
}
