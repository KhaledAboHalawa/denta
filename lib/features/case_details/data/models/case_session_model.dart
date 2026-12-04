import 'package:denta/features/case_details/domain/entities/case_session_entity.dart';
import 'package:denta/features/case_details/domain/entities/case_session_status.dart';

class CaseSessionModel {
  final String id;
  final int number;
  final DateTime date;
  final String status;
  final String note;
  final List<String> photoUrls;

  const CaseSessionModel({
    required this.id,
    required this.number,
    required this.date,
    required this.status,
    required this.note,
    required this.photoUrls,
  });

  factory CaseSessionModel.fromJson(Map<String, dynamic> json) =>
      CaseSessionModel(
        id: json['id']?.toString() ?? '',
        number: (json['number'] as num?)?.toInt() ?? 0,
        date:
            DateTime.tryParse(json['date']?.toString() ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        status: json['status']?.toString() ?? '',
        note: json['note']?.toString() ?? '',
        photoUrls: (json['photos'] as List? ?? [])
            .map((e) => e.toString())
            .toList(),
      );

  CaseSessionEntity toEntity() => CaseSessionEntity(
    id: id,
    number: number,
    date: date,
    status: status == CaseSessionStatus.scheduled.name
        ? CaseSessionStatus.scheduled
        : CaseSessionStatus.completed,
    note: note,
    photoUrls: photoUrls,
  );
}
