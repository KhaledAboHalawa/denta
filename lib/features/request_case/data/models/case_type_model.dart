import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';

class CaseTypeModel {
  final String id;
  final String name;

  const CaseTypeModel({required this.id, required this.name});

  factory CaseTypeModel.fromJson(Map<String, dynamic> json) => CaseTypeModel(
    id: json['id']?.toString() ?? '',
    name: json['name']?.toString() ?? '',
  );

  CaseTypeEntity toEntity() => CaseTypeEntity(id: id, name: name);
}
