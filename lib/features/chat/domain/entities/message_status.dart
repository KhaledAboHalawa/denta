/// Where one of my messages is on its way to being read.
enum MessageStatus {
  /// Saved on this device and waiting for a connection (the outbox).
  pending,

  /// The server has it.
  sent,

  /// It reached the other person's device.
  delivered,

  /// The other person opened the chat and read it.
  seen,

  /// An attachment whose upload failed. Tap to retry.
  failed;

  int get _rank => switch (this) {
    MessageStatus.failed => -1,
    MessageStatus.pending => 0,
    MessageStatus.sent => 1,
    MessageStatus.delivered => 2,
    MessageStatus.seen => 3,
  };

  /// The one that is further along, so a late or repeated event never moves
  /// a message backwards (seen never turns back into delivered).
  MessageStatus furthestWith(MessageStatus other) =>
      other._rank > _rank ? other : this;

  static MessageStatus fromName(String? name) =>
      MessageStatus.values.asNameMap()[name] ?? MessageStatus.sent;
}
