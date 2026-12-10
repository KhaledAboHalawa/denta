import 'package:denta/core/di/dependency_injection.dart';
import 'package:denta/core/utils/app_images.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/presence_status.dart';
import '../cubit/chat_cubit.dart';
import '../utils/chat_args.dart';
import '../widgets/chat_header.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/chat_messages_list.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.args});

  final ChatArgs args;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  // Placeholder until the backend sends the patient's avatar.
  static final String _patientAvatar = AppImages.femaleAvatars.first;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToLatest() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ChatCubit>()..doIntent(ChatLoadEvent(widget.args.caseId)),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              BlocSelector<ChatCubit, ChatState, PresenceStatus>(
                selector: (state) => state.presence,
                builder: (context, presence) => ChatHeader(
                  patientName: widget.args.patientName,
                  patientAvatar: _patientAvatar,
                  presence: presence,
                ),
              ),
              Expanded(
                child: ChatMessagesList(
                  caseId: widget.args.caseId,
                  controller: _scrollController,
                  patientAvatar: _patientAvatar,
                ),
              ),
              ChatInputBar(onSent: _scrollToLatest),
            ],
          ),
        ),
      ),
    );
  }
}
