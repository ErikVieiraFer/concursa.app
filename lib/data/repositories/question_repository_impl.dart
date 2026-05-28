import '../../core/constants/subjects.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/repositories/i_question_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../datasources/local_datasource.dart';
import '../models/question_model.dart';
import '../services/ai_question_service.dart';

class QuestionRepositoryImpl implements IQuestionRepository {
  final FirestoreDataSource _remote;
  final LocalDataSource _local;
  final AIQuestionService _aiService;

  QuestionRepositoryImpl(this._remote, this._local,
      {AIQuestionService? aiService})
      : _aiService = aiService ?? AIQuestionService();

  @override
  List<QuestionEntity> getBankQuestions(String subjectId) =>
      _local.getQuestions(subjectId);

  @override
  Future<List<QuestionEntity>> generateAIQuestions(String subjectId) async {
    final subject = AppSubjects.findById(subjectId);
    final questions = await _aiService.generateQuestions(
      subjectId: subjectId,
      subjectName: subject?.name ?? subjectId,
    );
    // Cache no Firestore em background (sem bloquear a UI)
    for (final q in questions) {
      saveQuestion(q);
    }
    return questions;
  }

  @override
  Future<void> saveQuestion(QuestionEntity question) =>
      _remote.saveQuestion(QuestionModel(
        id: question.id,
        subjectId: question.subjectId,
        source: question.source,
        question: question.question,
        options: question.options,
        correct: question.correct,
        explanation: question.explanation,
      ));
}
