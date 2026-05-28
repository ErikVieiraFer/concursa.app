import 'package:equatable/equatable.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String subjectId;
  final String source;      // 'bank' | 'ai'
  final String question;
  final List<String> options; // exactly 5
  final int correct;           // index 0–4
  final String explanation;
  final int phaseNumber;       // 1–10 para banco; 0 para IA
  final String topic;          // tópico da fase (vazio para IA)

  const QuestionEntity({
    required this.id,
    required this.subjectId,
    required this.source,
    required this.question,
    required this.options,
    required this.correct,
    required this.explanation,
    this.phaseNumber = 0,
    this.topic = '',
  });

  @override
  List<Object?> get props => [
        id, subjectId, source, question, options,
        correct, explanation, phaseNumber, topic,
      ];
}
