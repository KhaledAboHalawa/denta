import 'package:denta/features/request_case/domain/entities/case_request_limits.dart';
import 'package:injectable/injectable.dart';

/// Rules for the lists on the request form (keywords, patient questions and
/// photos). Each method returns the new list and leaves the given one alone.
@lazySingleton
class CaseRequestListsUseCase {
  /// Adds [input] unless it is blank or already there (case-insensitive).
  List<String> addKeyword(List<String> current, String input) =>
      _addUnique(current, input);

  /// Like [addKeyword], and ignores anything past the question limit.
  List<String> addQuestion(List<String> current, String input) {
    if (current.length >= CaseRequestLimits.maxQuestions) return current;
    return _addUnique(current, input);
  }

  /// Adds the [picked] photos, skipping duplicates and anything past the
  /// photo limit.
  List<String> addPhotos(List<String> current, List<String> picked) {
    final merged = [
      ...current,
      ...picked.where((path) => !current.contains(path)),
    ];
    return merged.take(CaseRequestLimits.maxPhotos).toList();
  }

  List<String> _addUnique(List<String> current, String input) {
    final item = input.trim();
    if (item.isEmpty) return current;
    final exists = current.any(
      (other) => other.toLowerCase() == item.toLowerCase(),
    );
    return exists ? current : [...current, item];
  }
}
