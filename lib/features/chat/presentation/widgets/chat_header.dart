import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/features/chat/domain/entities/presence_status.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'chat_avatar.dart';

/// Back button, the patient's avatar and name, and whether they are online.
class ChatHeader extends StatelessWidget {
  const ChatHeader({
    super.key,
    required this.patientName,
    required this.patientAvatar,
    required this.presence,
  });

  final String patientName;
  final String patientAvatar;
  final PresenceStatus presence;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final isOnline = presence == PresenceStatus.online;

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 20, top: 8, bottom: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (context.canPop()) context.pop();
            },
            icon: SvgPicture.asset(
              Directionality.of(context) == TextDirection.rtl
                  ? AppIcons.chevronRight
                  : AppIcons.chevronLeft,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          const SizedBox(width: 4),
          ChatAvatar(asset: patientAvatar, size: 68),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  patientName,
                  style: context.text.heading3,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isOnline ? colors.success : colors.info,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isOnline ? l10n.chatOnline : l10n.chatOffline,
                      style: context.text.captionDefault.copyWith(
                        color: colors.textMain,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
