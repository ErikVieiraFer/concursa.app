// SOLID — Dependency Inversion: camadas superiores dependem desta abstração
import '../entities/user_entity.dart';

abstract class IAuthRepository {
  /// Stream que emite o usuário logado ou null quando deslogado
  Stream<UserEntity?> get authStateChanges;

  /// Retorna o usuário atual ou null
  Future<UserEntity?> getCurrentUser();

  /// Login com Google OAuth
  Future<UserEntity> signInWithGoogle();

  /// Login com e-mail e senha
  Future<UserEntity> signInWithEmail(String email, String password);

  /// Cadastro com e-mail e senha
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  });

  /// Logout
  Future<void> signOut();

  /// Atualiza o streak do usuário no Firestore
  Future<void> updateStreak(String userId);
}
