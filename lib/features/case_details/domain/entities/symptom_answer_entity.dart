import 'package:equatable/equatable.dart';

/// A question the student asked the patient, and the patient's answer.
class SymptomAnswerEntity extends Equatable {
  const SymptomAnswerEntity({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  List<Object?> get props => [question, answer];
}
