/// What logging a session led to.
enum LogSessionOutcome {
  /// The case goes on; the session is saved.
  sessionSaved,

  /// The last session was saved and the case is complete.
  caseCompleted,

  /// The last session was saved and the patient was asked to consent to a
  /// referral.
  referralRequested,
}
