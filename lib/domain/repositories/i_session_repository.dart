import '../entities/session_entity.dart';

abstract class ISessionRepository {
  /// Persiste uma sessão de estudo no Firestore
  Future<void> saveSession(SessionEntity session);

  /// Retorna todas as sessões de um usuário
  Future<List<SessionEntity>> getSessionsByUser(String userId);

  /// Retorna stats agregadas por subject
  /// Retorna: { subjectId: { total, correct } }
  Future<Map<String, Map<String, int>>> getStatsBySubject(String userId);
}
