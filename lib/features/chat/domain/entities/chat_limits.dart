abstract final class ChatLimits {
  /// Largest document that can be attached (images are already downscaled
  /// when they are picked).
  static const int maxDocumentBytes = 10 * 1024 * 1024;

  /// The typing animation hides itself if no new typing event arrives.
  static const Duration typingTimeout = Duration(seconds: 4);
}
