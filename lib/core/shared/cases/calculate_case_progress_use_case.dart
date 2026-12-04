import 'package:injectable/injectable.dart';

@lazySingleton
class CalculateCaseProgressUseCase {
  /// Share of the planned visits reached so far, between 0.0 and 1.0.
  double call({required int currentVisit, required int totalVisits}) {
    if (totalVisits <= 0) return 0;
    return (currentVisit / totalVisits).clamp(0.0, 1.0).toDouble();
  }
}
