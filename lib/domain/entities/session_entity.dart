import 'package:equatable/equatable.dart';

class SessionEntity extends Equatable {
  final String id;
  final String userId;
  final String subjectId;
  final String mode; // 'bank' | 'ai'
  final int totalQuestions;
  final int correctAnswers;
  final int durationSecs;
  final DateTime createdAt;

  const SessionEntity({
    required this.id,
    required this.userId,
    required this.subjectId,
    required this.mode,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.durationSecs,
    required this.createdAt,
  });

  double get accuracy =>
      totalQuestions > 0 ? correctAnswers / totalQuestions : 0.0;

  int get accuracyPercent => (accuracy * 100).round();

  @override
  List<Object?> get props => [id, userId, subjectId, mode, totalQuestions, correctAnswers, durationSecs, createdAt];
}
