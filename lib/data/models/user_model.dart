import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    super.email,
    required super.streak,
    required super.lastStudyDate,
    required super.createdAt,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      name: data['name'] as String? ?? '',
      email: data['email'] as String?,
      streak: (data['streak'] as num?)?.toInt() ?? 0,
      lastStudyDate: (data['lastStudyDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
        'name': name,
        'email': email,
        'streak': streak,
        'lastStudyDate': Timestamp.fromDate(lastStudyDate),
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
        id: entity.id,
        name: entity.name,
        email: entity.email,
        streak: entity.streak,
        lastStudyDate: entity.lastStudyDate,
        createdAt: entity.createdAt,
      );
}
