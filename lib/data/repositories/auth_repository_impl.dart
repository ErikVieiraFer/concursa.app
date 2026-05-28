import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../datasources/firestore_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final FirestoreDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Stream<UserEntity?> get authStateChanges async* {
    await for (final firebaseUser in _dataSource.firebaseAuthStream) {
      if (firebaseUser == null) {
        yield null;
      } else {
        final user = await _dataSource.getUser(firebaseUser.uid);
        yield user;
      }
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final uid = _dataSource.currentUid;
    if (uid == null) return null;
    return _dataSource.getUser(uid);
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    final credential = await _dataSource.signInWithGoogle();
    return _findOrCreateUser(credential.user!);
  }

  @override
  Future<UserEntity> signInWithEmail(String email, String password) async {
    final credential = await _dataSource.signInWithEmail(email, password);
    return _findOrCreateUser(credential.user!);
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    final credential = await _dataSource.signUpWithEmail(email, password);
    final user = credential.user!;
    final newUser = UserModel(
      id: user.uid,
      name: name,
      email: email,
      streak: 0,
      lastStudyDate: DateTime.now(),
      createdAt: DateTime.now(),
    );
    await _dataSource.createUser(newUser);
    return newUser;
  }

  @override
  Future<void> signOut() => _dataSource.signOut();

  @override
  Future<void> updateStreak(String userId) async {
    final user = await _dataSource.getUser(userId);
    if (user == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastStudy = DateTime(
      user.lastStudyDate.year,
      user.lastStudyDate.month,
      user.lastStudyDate.day,
    );

    int newStreak = user.streak;
    if (today.difference(lastStudy).inDays == 1) {
      // Estudou ontem → incrementa streak
      newStreak++;
    } else if (today.difference(lastStudy).inDays > 1) {
      // Quebrou a sequência
      newStreak = 1;
    }
    // Mesmo dia → não altera streak

    await _dataSource.updateUserStreak(userId, newStreak, now);
  }

  // ─── Private ─────────────────────────────────────

  Future<UserEntity> _findOrCreateUser(User firebaseUser) async {
    final existing = await _dataSource.getUser(firebaseUser.uid);
    if (existing != null) return existing;

    final newUser = UserModel(
      id: firebaseUser.uid,
      name: firebaseUser.displayName ?? 'Usuário',
      email: firebaseUser.email,
      streak: 0,
      lastStudyDate: DateTime.now(),
      createdAt: DateTime.now(),
    );
    await _dataSource.createUser(newUser);
    return newUser;
  }
}
