import '../../core/constants/question_bank.dart';
import '../../domain/entities/question_entity.dart';

/// Fonte de dados local — banco fixo de questões (offline-first)
class LocalDataSource {
  List<QuestionEntity> getQuestions(String subjectId) =>
      QuestionBank.getBySubject(subjectId);
}
