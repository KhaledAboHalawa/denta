/// Limits of a case request. Enforced by the use cases; the UI only displays
/// them (character counter, "2/5").
abstract final class CaseRequestLimits {
  static const int requirementsMaxLength = 250;
  static const int maxQuestions = 5;
  static const int maxPhotos = 5;
}
