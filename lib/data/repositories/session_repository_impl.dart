import '../../domain/entities/session_entity.dart';
import '../../domain/repositories/i_session_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../models/session_model.dart';

class SessionRepositoryImpl implements ISessionRepository {
  final FirestoreDataSource _dataSource;

  SessionRepositoryImpl(this._dataSource);

  @override
  Future<void> saveSession(SessionEntity session) =>
      _dataSource.saveSession(SessionModel.fromEntity(session));

  @override
  Future<List<SessionEntity>> getSessionsByUser(String userId) =>
      _dataSource.getSessionsByUser(userId);

  @override
  Future<Map<String, Map<String, int>>> getStatsBySubject(
      String userId) async {
    final sessions = await _dataSource.getSessionsByUser(userId);
    final Map<String, Map<String, int>> stats = {};

    for (final session in sessions) {
      final sid = session.subjectId;
      stats[sid] ??= {'total': 0, 'correct': 0};
      stats[sid]!['total'] = stats[sid]!['total']! + session.totalQuestions;
      stats[sid]!['correct'] =
          stats[sid]!['correct']! + session.correctAnswers;
    }
    return stats;
  }
}
