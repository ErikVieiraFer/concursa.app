import 'package:equatable/equatable.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final int totalQuestions;
  final int totalCorrect;
  final int streak;
  final bool studiedToday;
  /// { subjectId: { 'total': int, 'correct': int } }
  final Map<String, Map<String, int>> statsBySubject;

  const DashboardLoaded({
    required this.totalQuestions,
    required this.totalCorrect,
    required this.streak,
    required this.studiedToday,
    required this.statsBySubject,
  });

  int get globalAccuracyPercent =>
      totalQuestions > 0 ? (totalCorrect / totalQuestions * 100).round() : 0;

  @override
  List<Object?> get props => [totalQuestions, totalCorrect, streak, studiedToday, statsBySubject];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);
  @override
  List<Object?> get props => [message];
}
