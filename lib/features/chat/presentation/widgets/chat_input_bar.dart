import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/chat_cubit.dart';
import '../utils/chat_attachment_picker.dart';
import 'attachment_sheet.dart';

/// The text field with the paperclip, and the send button.
class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key, required this.onSent});

  /// Called after something was sent, so the list can scroll to it.
  final VoidCallback onSent;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<ChatCubit>().doIntent(ChatSendTextEvent(text));
    _controller.clear();
    widget.onSent();
  }

  Future<void> _attach() async {
    // Otherwise the keyboard comes back by itself when the sheet closes.
    FocusManager.instance.primaryFocus?.unfocus();
    final source = await showAttachmentSheet(context);
    if (source == null || !mounted) return;

    final picked = await pickChatAttachments(source);
    if (!mounted) return;

    final cubit = context.read<ChatCubit>();
    for (final attachment in picked.attachments) {
      cubit.doIntent(ChatSendAttachmentEvent(attachment));
    }
    if (picked.hasTooLarge) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.chatFileTooLarge)),
      );
    }
    if (picked.attachments.isNotEmpty) widget.onSent();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 53),
              padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
              decoration: BoxDecoration(
                border: Border.all(color: colors.primaryActive),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      keyboardType: TextInputType.multiline,
                      textCapitalization: TextCapitalization.sentences,
                      style: context.text.labelDefault,
                      cursorColor: colors.primary,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        hintText: l10n.chatTypeMessageHint,
                        hintStyle: context.text.labelDefault.copyWith(
                          color: colors.info,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _attach,
                    icon: SvgPicture.asset(
                      AppIcons.paperclip,
                      width: 23,
                      height: 23,
                      colorFilter: ColorFilter.mode(
                        colors.info,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: _send,
            child: Container(
              width: 53,
              height: 53,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.primaryAccent,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                AppIcons.send,
                width: 26,
                height: 26,
                colorFilter: ColorFilter.mode(colors.white, BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
