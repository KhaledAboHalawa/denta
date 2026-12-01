import 'package:denta/features/request_case/domain/entities/case_request_limits.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddPatientQuestionUseCase {
  /// Returns [current] with [input] added, ignoring blank input, repeated
  /// questions (case-insensitive) and anything past the question limit.
  List<String> call(List<String> current, String input) {
    final question = input.trim();
    if (question.isEmpty) return current;
    if (current.length >= CaseRequestLimits.maxQuestions) return current;
    final exists = current.any(
      (item) => item.toLowerCase() == question.toLowerCase(),
    );
    return exists ? current : [...current, question];
  }
}
