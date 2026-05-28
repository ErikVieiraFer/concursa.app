import 'package:equatable/equatable.dart';
import '../../../domain/entities/question_entity.dart';

abstract class StudyState extends Equatable {
  const StudyState();
  @override
  List<Object?> get props => [];
}

class StudyInitial extends StudyState {
  const StudyInitial();
}

class StudyLoading extends StudyState {
  const StudyLoading();
}

class StudySessionActive extends StudyState {
  final String subjectId;
  final String mode; // 'bank' | 'ai'
  final List<QuestionEntity> questions;
  final int currentIndex;
  final int? selectedOption;   // null se ainda não escolheu
  final bool isConfirmed;      // true depois de confirmar
  final List<bool> answers;    // histórico de acertos
  final int elapsedSecs;

  const StudySessionActive({
    required this.subjectId,
    required this.mode,
    required this.questions,
    required this.currentIndex,
    this.selectedOption,
    required this.isConfirmed,
    required this.answers,
    required this.elapsedSecs,
  });

  QuestionEntity get currentQuestion => questions[currentIndex];
  int get totalQuestions => questions.length;
  bool get isLastQuestion => currentIndex >= totalQuestions - 1;

  StudySessionActive copyWith({
    int? currentIndex,
    int? selectedOption,
    bool? isConfirmed,
    List<bool>? answers,
    int? elapsedSecs,
    bool clearSelected = false,
  }) =>
      StudySessionActive(
        subjectId: subjectId,
        mode: mode,
        questions: questions,
        currentIndex: currentIndex ?? this.currentIndex,
        selectedOption: clearSelected ? null : (selectedOption ?? this.selectedOption),
        isConfirmed: isConfirmed ?? this.isConfirmed,
        answers: answers ?? this.answers,
        elapsedSecs: elapsedSecs ?? this.elapsedSecs,
      );

  @override
  List<Object?> get props => [subjectId, mode, questions, currentIndex, selectedOption, isConfirmed, answers, elapsedSecs];
}

class StudySessionComplete extends StudyState {
  final String subjectId;
  final String mode;
  final int totalQuestions;
  final int correctAnswers;
  final int durationSecs;
  final List<bool> answers;

  const StudySessionComplete({
    required this.subjectId,
    required this.mode,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.durationSecs,
    required this.answers,
  });

  int get accuracyPercent =>
      totalQuestions > 0 ? (correctAnswers / totalQuestions * 100).round() : 0;

  @override
  List<Object?> get props => [subjectId, mode, totalQuestions, correctAnswers, durationSecs, answers];
}

class StudyError extends StudyState {
  final String message;
  const StudyError(this.message);
  @override
  List<Object?> get props => [message];
}
