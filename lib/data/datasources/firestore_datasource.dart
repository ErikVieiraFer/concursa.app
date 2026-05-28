import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../core/errors/failures.dart';
import '../models/user_model.dart';
import '../models/session_model.dart';
import '../models/question_model.dart';

/// Responsabilidade única: acesso ao Firebase (Auth + Firestore)
class FirestoreDataSource {
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  final GoogleSignIn _googleSignIn;

  FirestoreDataSource({
    FirebaseAuth? auth,
    FirebaseFirestore? db,
    GoogleSignIn? googleSignIn,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _db = db ?? FirebaseFirestore.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  // ─── Auth ────────────────────────────────────────

  Stream<User?> get firebaseAuthStream => _auth.authStateChanges();

  Future<UserCredential> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) throw const AuthFailure('Login cancelado');
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(e.message ?? 'Erro de autenticação');
    }
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapAuthError(e.code));
    }
  }

  Future<UserCredential> signUpWithEmail(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapAuthError(e.code));
    }
  }

  Future<void> signOut() async {
    await Future.wait([_auth.signOut(), _googleSignIn.signOut()]);
  }

  String? get currentUid => _auth.currentUser?.uid;

  // ─── Users ───────────────────────────────────────

  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao buscar usuário');
    }
  }

  Future<void> createUser(UserModel user) async {
    try {
      await _db
          .collection('users')
          .doc(user.id)
          .set(user.toFirestore(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao criar usuário');
    }
  }

  Future<void> updateUserStreak(String uid, int streak, DateTime date) async {
    try {
      await _db.collection('users').doc(uid).update({
        'streak': streak,
        'lastStudyDate': Timestamp.fromDate(date),
      });
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao atualizar streak');
    }
  }

  // ─── Sessions ─────────────────────────────────────

  Future<void> saveSession(SessionModel session) async {
    try {
      await _db
          .collection('sessions')
          .doc(session.id)
          .set(session.toFirestore());
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao salvar sessão');
    }
  }

  Future<List<SessionModel>> getSessionsByUser(String userId) async {
    try {
      final snap = await _db
          .collection('sessions')
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();
      return snap.docs.map(SessionModel.fromFirestore).toList();
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao buscar sessões');
    }
  }

  // ─── Questions ────────────────────────────────────

  Future<void> saveQuestion(QuestionModel question) async {
    try {
      await _db
          .collection('questions')
          .doc(question.id)
          .set(question.toFirestore());
    } on FirebaseException catch (e) {
      throw FirestoreFailure(e.message ?? 'Erro ao salvar questão');
    }
  }

  // ─── Utils ───────────────────────────────────────

  String _mapAuthError(String code) => switch (code) {
        'user-not-found' => 'Usuário não encontrado.',
        'wrong-password' => 'Senha incorreta.',
        'email-already-in-use' => 'E-mail já cadastrado.',
        'weak-password' => 'Senha muito fraca. Use ao menos 6 caracteres.',
        'invalid-email' => 'E-mail inválido.',
        'too-many-requests' => 'Muitas tentativas. Aguarde e tente novamente.',
        _ => 'Erro de autenticação. Tente novamente.',
      };
}
