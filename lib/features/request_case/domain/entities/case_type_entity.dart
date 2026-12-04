import 'package:equatable/equatable.dart';

class CaseTypeEntity extends Equatable {
  const CaseTypeEntity({required this.id, required this.name});

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}
