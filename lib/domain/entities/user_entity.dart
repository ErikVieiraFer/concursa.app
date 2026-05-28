import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String? email;
  final int streak;
  final DateTime lastStudyDate;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    this.email,
    required this.streak,
    required this.lastStudyDate,
    required this.createdAt,
  });

  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    int? streak,
    DateTime? lastStudyDate,
    DateTime? createdAt,
  }) =>
      UserEntity(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        streak: streak ?? this.streak,
        lastStudyDate: lastStudyDate ?? this.lastStudyDate,
        createdAt: createdAt ?? this.createdAt,
      );

  @override
  List<Object?> get props => [id, name, email, streak, lastStudyDate, createdAt];
}
