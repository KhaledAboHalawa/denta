import 'package:injectable/injectable.dart';

@lazySingleton
class AddKeywordUseCase {
  /// Returns [current] with [input] added, ignoring blank input and keywords
  /// already in the list (case-insensitive).
  List<String> call(List<String> current, String input) {
    final keyword = input.trim();
    if (keyword.isEmpty) return current;
    final exists = current.any(
      (item) => item.toLowerCase() == keyword.toLowerCase(),
    );
    return exists ? current : [...current, keyword];
  }
}
