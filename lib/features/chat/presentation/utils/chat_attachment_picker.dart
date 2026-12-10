import 'dart:io';

import 'package:denta/core/utils/media_picker.dart';
import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_limits.dart';
import 'package:image_picker/image_picker.dart';

enum AttachmentSource { camera, gallery, document }

class ChatPickResult {
  const ChatPickResult({required this.attachments, required this.hasTooLarge});

  final List<ChatAttachmentEntity> attachments;

  /// At least one document was skipped for being over the size limit.
  final bool hasTooLarge;
}

/// Lets the person pick what to attach and turns the files into attachments.
Future<ChatPickResult> pickChatAttachments(AttachmentSource source) async {
  final paths = switch (source) {
    AttachmentSource.camera => await _single(
      MediaPicker.pickImage(ImageSource.camera),
    ),
    AttachmentSource.gallery => await MediaPicker.pickImages(),
    AttachmentSource.document => await MediaPicker.pickDocuments(),
  };
  final type = source == AttachmentSource.document
      ? ChatAttachmentType.document
      : ChatAttachmentType.image;

  final attachments = <ChatAttachmentEntity>[];
  var hasTooLarge = false;
  for (final path in paths) {
    try {
      final size = await File(path).length();
      if (type == ChatAttachmentType.document &&
          size > ChatLimits.maxDocumentBytes) {
        hasTooLarge = true;
        continue;
      }
      attachments.add(
        ChatAttachmentEntity(
          type: type,
          name: path.split(RegExp(r'[\\/]')).last,
          sizeBytes: size,
          localPath: path,
        ),
      );
    } on FileSystemException {
      continue;
    }
  }
  return ChatPickResult(attachments: attachments, hasTooLarge: hasTooLarge);
}

Future<List<String>> _single(Future<String?> pick) async {
  final path = await pick;
  return path == null ? const [] : [path];
}
