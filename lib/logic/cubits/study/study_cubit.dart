import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../core/errors/failures.dart';
import '../../../domain/entities/session_entity.dart';
import '../../../domain/repositories/i_question_repository.dart';
import '../../../domain/repositories/i_session_repository.dart';
import 'study_state.dart';

class StudyCubit extends Cubit<StudyState> {
  final IQuestionRepository _questionRepo;
  final ISessionRepository _sessionRepo;
  final _uuid = const Uuid();

  Timer? _timer;

  StudyCubit(this._questionRepo, this._sessionRepo) : super(const StudyInitial());

  // ─── Session Start ────────────────────────────────

  Future<void> startBankSession(String subjectId) async {
    emit(const StudyLoading());
    try {
      final questions = _questionRepo.getBankQuestions(subjectId);
      if (questions.isEmpty) {
        emit(const StudyError('Nenhuma questão disponível.'));
        return;
      }
      _startSession(subjectId, 'bank', questions);
    } catch (e) {
      emit(StudyError(e.toString()));
    }
  }

  Future<void> startAISession(String subjectId) async {
    emit(const StudyLoading());
    try {
      final questions = await _questionRepo.generateAIQuestions(subjectId);
      _startSession(subjectId, 'ai', questions);
    } on AIGenerationFailure catch (e) {
      // Mostra erro claro ao usuário — sem fallback silencioso
      emit(StudyError('Falha na IA: ${e.message}'));
    } catch (e) {
      emit(StudyError(e.toString()));
    }
  }

  void _startSession(String subjectId, String mode, List questions) {
    _timer?.cancel();
    final session = StudySessionActive(
      subjectId: subjectId,
      mode: mode,
      questions: List.from(questions),
      currentIndex: 0,
      isConfirmed: false,
      answers: const [],
      elapsedSecs: 0,
    );
    emit(session);
    _startTimer();
  }

  // ─── Session Actions ──────────────────────────────

  void selectOption(int optionIndex) {
    final current = state as StudySessionActive?;
    if (current == null || current.isConfirmed) return;
    emit(current.copyWith(selectedOption: optionIndex));
  }

  void confirmAnswer() {
    final current = state as StudySessionActive?;
    if (current == null || current.selectedOption == null || current.isConfirmed) return;
    final isCorrect = current.selectedOption == current.currentQuestion.correct;
    emit(current.copyWith(isConfirmed: true, answers: [...current.answers, isCorrect]));
  }

  Future<void> nextQuestion(String userId) async {
    final current = state as StudySessionActive?;
    if (current == null || !current.isConfirmed) return;

    if (current.isLastQuestion) {
      await _finishSession(current, userId);
    } else {
      emit(current.copyWith(
        currentIndex: current.currentIndex + 1,
        isConfirmed: false,
        clearSelected: true,
      ));
    }
  }

  Future<void> _finishSession(StudySessionActive session, String userId) async {
    _timer?.cancel();
    final correct = session.answers.where((a) => a).length;

    // Persiste no Firestore (fire-and-forget — não bloqueia a UI)
    _sessionRepo
        .saveSession(SessionEntity(
          id: _uuid.v4(),
          userId: userId,
          subjectId: session.subjectId,
          mode: session.mode,
          totalQuestions: session.totalQuestions,
          correctAnswers: correct,
          durationSecs: session.elapsedSecs,
          createdAt: DateTime.now(),
        ))
        .catchError((_) {}); // Silencia erros de rede

    emit(StudySessionComplete(
      subjectId: session.subjectId,
      mode: session.mode,
      totalQuestions: session.totalQuestions,
      correctAnswers: correct,
      durationSecs: session.elapsedSecs,
      answers: session.answers,
    ));
  }

  void resetSession() {
    _timer?.cancel();
    emit(const StudyInitial());
  }

  // ─── Timer ────────────────────────────────────────

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = state as StudySessionActive?;
      if (current == null) { _timer?.cancel(); return; }
      emit(current.copyWith(elapsedSecs: current.elapsedSecs + 1));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
