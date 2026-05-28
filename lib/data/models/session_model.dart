import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/session_entity.dart';

class SessionModel extends SessionEntity {
  const SessionModel({
    required super.id,
    required super.userId,
    required super.subjectId,
    required super.mode,
    required super.totalQuestions,
    required super.correctAnswers,
    required super.durationSecs,
    required super.createdAt,
  });

  factory SessionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SessionModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      subjectId: data['subjectId'] as String? ?? '',
      mode: data['mode'] as String? ?? 'bank',
      totalQuestions: (data['totalQuestions'] as num?)?.toInt() ?? 0,
      correctAnswers: (data['correctAnswers'] as num?)?.toInt() ?? 0,
      durationSecs: (data['durationSecs'] as num?)?.toInt() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'subjectId': subjectId,
        'mode': mode,
        'totalQuestions': totalQuestions,
        'correctAnswers': correctAnswers,
        'durationSecs': durationSecs,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory SessionModel.fromEntity(SessionEntity entity) => SessionModel(
        id: entity.id,
        userId: entity.userId,
        subjectId: entity.subjectId,
        mode: entity.mode,
        totalQuestions: entity.totalQuestions,
        correctAnswers: entity.correctAnswers,
        durationSecs: entity.durationSecs,
        createdAt: entity.createdAt,
      );
}
