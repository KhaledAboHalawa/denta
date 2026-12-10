import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';

class ChatAttachmentModel {
  const ChatAttachmentModel({
    required this.type,
    required this.name,
    required this.sizeBytes,
    this.url,
    this.localPath,
  });

  final ChatAttachmentType type;
  final String name;
  final int sizeBytes;
  final String? url;
  final String? localPath;

  factory ChatAttachmentModel.fromJson(Map<String, dynamic> json) {
    return ChatAttachmentModel(
      type:
          ChatAttachmentType.values.asNameMap()[json['type']] ??
          ChatAttachmentType.document,
      name: json['name'] as String? ?? '',
      sizeBytes: (json['size'] as num?)?.toInt() ?? 0,
      url: json['url'] as String?,
      localPath: json['localPath'] as String?,
    );
  }

  factory ChatAttachmentModel.fromEntity(ChatAttachmentEntity entity) {
    return ChatAttachmentModel(
      type: entity.type,
      name: entity.name,
      sizeBytes: entity.sizeBytes,
      url: entity.url,
      localPath: entity.localPath,
    );
  }

  /// What the server gets. The path on this device never leaves it.
  Map<String, dynamic> toJson() => {
    'type': type.name,
    'name': name,
    'size': sizeBytes,
    'url': url,
  };

  /// What the local database keeps: the same plus the path on this device.
  Map<String, dynamic> toLocalJson() => {...toJson(), 'localPath': localPath};

  ChatAttachmentEntity toEntity() {
    return ChatAttachmentEntity(
      type: type,
      name: name,
      sizeBytes: sizeBytes,
      url: url,
      localPath: localPath,
    );
  }
}
