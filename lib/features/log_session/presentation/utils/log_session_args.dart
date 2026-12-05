/// What the log session screen needs to know about the case, passed in the
/// route's `extra`.
class LogSessionArgs {
  const LogSessionArgs({
    required this.caseId,
    required this.currentVisit,
    required this.totalVisits,
  });

  final String caseId;
  final int currentVisit;
  final int totalVisits;
}
