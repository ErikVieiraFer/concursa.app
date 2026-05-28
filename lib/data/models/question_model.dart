import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/question_entity.dart';

class QuestionModel extends QuestionEntity {
  const QuestionModel({
    required super.id,
    required super.subjectId,
    required super.source,
    required super.question,
    required super.options,
    required super.correct,
    required super.explanation,
  });

  factory QuestionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuestionModel(
      id: doc.id,
      subjectId: data['subjectId'] as String? ?? '',
      source: data['source'] as String? ?? 'ai',
      question: data['question'] as String? ?? '',
      options: List<String>.from(data['options'] as List? ?? []),
      correct: (data['correct'] as num?)?.toInt() ?? 0,
      explanation: data['explanation'] as String? ?? '',
    );
  }

  factory QuestionModel.fromJson(Map<String, dynamic> json, String subjectId) =>
      QuestionModel(
        id: json['id'] as String? ?? '',
        subjectId: subjectId,
        source: json['source'] as String? ?? 'ai',
        question: json['q'] as String? ?? json['question'] as String? ?? '',
        options: List<String>.from(json['opts'] as List? ?? json['options'] as List? ?? []),
        correct: (json['correct'] as num?)?.toInt() ?? 0,
        explanation: json['exp'] as String? ?? json['explanation'] as String? ?? '',
      );

  Map<String, dynamic> toFirestore() => {
        'subjectId': subjectId,
        'source': source,
        'question': question,
        'options': options,
        'correct': correct,
        'explanation': explanation,
      };
}
