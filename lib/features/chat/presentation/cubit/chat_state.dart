part of 'chat_cubit.dart';

class ChatState extends Equatable {
  const ChatState({
    required this.messages,
    this.presence = PresenceStatus.offline,
    this.isOtherTyping = false,
    this.isConnected = false,
    this.uploadProgress = const {},
  });

  const ChatState.initial() : this(messages: const BaseState.initial());

  /// Oldest first. While loading, or when loading failed, `data` still holds
  /// whatever the device had, so an offline chat shows its messages.
  final BaseState<List<ChatMessageEntity>> messages;
  final PresenceStatus presence;

  /// Drives the typing animation in the conversation.
  final bool isOtherTyping;
  final bool isConnected;

  /// Upload progress (0 to 1) by `clientId`, only while a file is uploading.
  final Map<String, double> uploadProgress;

  ChatState copyWith({
    BaseState<List<ChatMessageEntity>>? messages,
    PresenceStatus? presence,
    bool? isOtherTyping,
    bool? isConnected,
    Map<String, double>? uploadProgress,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      presence: presence ?? this.presence,
      isOtherTyping: isOtherTyping ?? this.isOtherTyping,
      isConnected: isConnected ?? this.isConnected,
      uploadProgress: uploadProgress ?? this.uploadProgress,
    );
  }

  @override
  List<Object?> get props => [
    messages,
    presence,
    isOtherTyping,
    isConnected,
    uploadProgress,
  ];
}
