import '../entities/question_entity.dart';

abstract class IQuestionRepository {
  /// Retorna questões do banco local (offline-first)
  List<QuestionEntity> getBankQuestions(String subjectId);

  /// Gera questões via Claude API
  Future<List<QuestionEntity>> generateAIQuestions(String subjectId);

  /// Persiste questão gerada por IA no Firestore (para cache)
  Future<void> saveQuestion(QuestionEntity question);
}
