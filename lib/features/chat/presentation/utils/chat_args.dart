/// What the chat screen needs to know about the case, passed in the route's
/// `extra`.
class ChatArgs {
  const ChatArgs({required this.caseId, required this.patientName});

  final String caseId;
  final String patientName;
}
