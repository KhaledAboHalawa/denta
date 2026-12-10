import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/chat_cubit.dart';
import 'message_bubble.dart';
import 'typing_indicator_bubble.dart';

/// The conversation. The list is reversed so it stays pinned to the newest
/// message, with the typing animation as the very last item.
class ChatMessagesList extends StatelessWidget {
  const ChatMessagesList({
    super.key,
    required this.caseId,
    required this.controller,
    required this.patientAvatar,
  });

  final String caseId;
  final ScrollController controller;
  final String patientAvatar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        final messages = state.messages.data ?? const [];

        if (messages.isEmpty && !state.isOtherTyping) {
          if (state.messages.isError) {
            return Center(
              child: InkWell(
                onTap: () =>
                    context.read<ChatCubit>().doIntent(ChatLoadEvent(caseId)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    l10n.chatLoadFailed,
                    textAlign: TextAlign.center,
                    style: context.text.bodyDefault.copyWith(
                      color: context.appColors.primary,
                    ),
                  ),
                ),
              ),
            );
          }
          if (state.messages.isSuccess) {
            return Center(
              child: Text(
                l10n.chatEmpty,
                textAlign: TextAlign.center,
                style: context.text.bodyDefault.copyWith(
                  color: context.appColors.info,
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        }

        final newestFirst = messages.reversed.toList();
        final typing = state.isOtherTyping;

        return ListView.builder(
          controller: controller,
          reverse: true,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 12),
          itemCount: newestFirst.length + (typing ? 1 : 0),
          itemBuilder: (context, index) {
            if (typing && index == 0) {
              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: TypingIndicatorBubble(patientAvatar: patientAvatar),
              );
            }
            final message = newestFirst[typing ? index - 1 : index];
            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: MessageBubble(
                key: ValueKey(message.clientId),
                message: message,
                patientAvatar: patientAvatar,
                uploadProgress: state.uploadProgress[message.clientId],
                onRetry: () => context.read<ChatCubit>().doIntent(
                  ChatRetryAttachmentEvent(message.clientId),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
