import 'package:denta/features/case_details/domain/entities/symptom_answer_entity.dart';

class SymptomAnswerModel {
  final String question;
  final String answer;

  const SymptomAnswerModel({required this.question, required this.answer});

  factory SymptomAnswerModel.fromJson(Map<String, dynamic> json) =>
      SymptomAnswerModel(
        question: json['question']?.toString() ?? '',
        answer: json['answer']?.toString() ?? '',
      );

  SymptomAnswerEntity toEntity() =>
      SymptomAnswerEntity(question: question, answer: answer);
}
