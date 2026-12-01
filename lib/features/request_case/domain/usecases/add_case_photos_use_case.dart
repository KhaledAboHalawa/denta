import 'package:denta/features/request_case/domain/entities/case_request_limits.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddCasePhotosUseCase {
  /// Returns [current] with the [picked] photos added, skipping duplicates
  /// and anything past the photo limit.
  List<String> call(List<String> current, List<String> picked) {
    final merged = [
      ...current,
      ...picked.where((path) => !current.contains(path)),
    ];
    return merged.take(CaseRequestLimits.maxPhotos).toList();
  }
}
