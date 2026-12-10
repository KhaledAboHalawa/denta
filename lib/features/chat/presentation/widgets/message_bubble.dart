import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'chat_avatar.dart';

/// One message. Mine sit at the end in purple with the delivery ticks; the
/// patient's sit at the start in light purple with their avatar.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.patientAvatar,
    required this.onRetry,
    this.uploadProgress,
  });

  final ChatMessageEntity message;
  final String patientAvatar;
  final VoidCallback onRetry;

  /// 0 to 1 while the attachment uploads, null otherwise.
  final double? uploadProgress;

  static const double _maxWidth = 276;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final mine = message.isMine;

    final bubble = GestureDetector(
      onTap: message.status == MessageStatus.failed ? onRetry : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: mine ? colors.primaryAccent : colors.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: _BubbleContent(
              message: message,
              uploadProgress: uploadProgress,
            ),
          ),
        ),
      ),
    );

    if (mine) {
      return Align(alignment: AlignmentDirectional.centerEnd, child: bubble);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ChatAvatar(asset: patientAvatar, size: 38),
        const SizedBox(width: 12),
        Flexible(child: bubble),
      ],
    );
  }
}

class _BubbleContent extends StatelessWidget {
  const _BubbleContent({required this.message, required this.uploadProgress});

  final ChatMessageEntity message;
  final double? uploadProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final mine = message.isMine;
    final textColor = mine ? colors.textLight : colors.textMain;
    final textStyle = context.text.bodyMedium.copyWith(color: textColor);
    final attachment = message.attachment;
    final footer = _Footer(message: message);

    if (attachment == null) {
      // The time sits in the free corner of the last line. The invisible
      // placeholder at the end of the text keeps the words from running
      // under it.
      return Stack(
        children: [
          Text.rich(
            TextSpan(
              text: message.text,
              style: textStyle,
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.bottom,
                  child: SizedBox(width: mine ? 76 : 58, height: 16),
                ),
              ],
            ),
          ),
          PositionedDirectional(end: 0, bottom: 0, child: footer),
        ],
      );
    }

    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          switch (attachment.type) {
            ChatAttachmentType.image => _ImageAttachment(
              attachment: attachment,
              progress: uploadProgress,
            ),
            ChatAttachmentType.document => _DocumentAttachment(
              attachment: attachment,
              progress: uploadProgress,
              mine: mine,
            ),
          },
          if (message.text.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(message.text, style: textStyle),
          ],
          if (message.status == MessageStatus.failed) ...[
            const SizedBox(height: 8),
            Text(
              l10n.chatUploadFailedRetry,
              style: context.text.captionDefault.copyWith(
                color: mine ? colors.white : colors.error,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Align(alignment: AlignmentDirectional.centerEnd, child: footer),
        ],
      ),
    );
  }
}

/// The time, and for my messages the delivery tick.
class _Footer extends StatelessWidget {
  const _Footer({required this.message});

  final ChatMessageEntity message;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final mine = message.isMine;
    final color = mine ? colors.white : colors.textMain;
    final locale = Localizations.localeOf(context).toString();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          DateFormat.jm(locale).format(message.sentAt),
          style: context.text.captionDefault.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
        if (mine) ...[
          const SizedBox(width: 4),
          _StatusIcon(status: message.status, color: color),
        ],
      ],
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.status, required this.color});

  final MessageStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final (asset, opacity) = switch (status) {
      MessageStatus.pending => (AppIcons.clock, 1.0),
      MessageStatus.sent => (AppIcons.check, 1.0),
      MessageStatus.delivered => (AppIcons.checkCheck, 0.6),
      MessageStatus.seen => (AppIcons.checkCheck, 1.0),
      MessageStatus.failed => (AppIcons.alertCircle, 1.0),
    };

    return Opacity(
      opacity: opacity,
      child: SvgPicture.asset(
        asset,
        width: 14,
        height: 14,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}

class _ImageAttachment extends StatelessWidget {
  const _ImageAttachment({required this.attachment, required this.progress});

  final ChatAttachmentEntity attachment;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final placeholder = ColoredBox(
      color: colors.secondary,
      child: Icon(Icons.image_outlined, color: colors.primary),
    );

    Widget remote() {
      final url = attachment.url;
      if (url == null) return placeholder;
      return CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => placeholder,
      );
    }

    // My own photo is shown from the device, so it appears instantly and
    // works offline; the url is the fallback.
    final path = attachment.localPath;

    return SizedBox(
      height: 160,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (path != null)
              Image.file(
                File(path),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => remote(),
              )
            else
              remote(),
            if (progress != null)
              ColoredBox(
                color: colors.accent.withValues(alpha: 0.5),
                child: Center(
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 3,
                      color: colors.white,
                      backgroundColor: colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DocumentAttachment extends StatelessWidget {
  const _DocumentAttachment({
    required this.attachment,
    required this.progress,
    required this.mine,
  });

  final ChatAttachmentEntity attachment;
  final double? progress;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accent = mine ? colors.white : colors.primary;
    final nameColor = mine ? colors.textLight : colors.textMain;

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: mine
                ? colors.white.withValues(alpha: 0.2)
                : colors.secondaryLight,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            AppIcons.fileText,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(accent, BlendMode.srcIn),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                attachment.name,
                style: context.text.labelDefault.copyWith(color: nameColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              if (progress != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 4,
                    color: accent,
                    backgroundColor: accent.withValues(alpha: 0.3),
                  ),
                )
              else
                Text(
                  _formatSize(attachment.sizeBytes),
                  style: context.text.captionDefault.copyWith(
                    color: mine ? colors.textLight : colors.infoDark,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  static String _formatSize(int bytes) {
    if (bytes < 1024 * 1024) return '${(bytes / 1024).ceil()} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
