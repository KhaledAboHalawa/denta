/// Limits of a logged session. Enforced by `LogSessionRulesUseCase`; the UI
/// only displays them (character counter).
abstract final class LogSessionLimits {
  static const int noteMaxLength = 250;
  static const int maxPhotos = 5;
}
