import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/date_utils.dart';
import '../../../domain/repositories/i_auth_repository.dart';
import '../../../domain/repositories/i_session_repository.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final ISessionRepository _sessionRepo;
  final IAuthRepository _authRepo;

  DashboardCubit(this._sessionRepo, this._authRepo)
      : super(const DashboardInitial());

  Future<void> load(String userId) async {
    emit(const DashboardLoading());
    try {
      final statsBySubject = await _sessionRepo.getStatsBySubject(userId);
      final user = await _authRepo.getCurrentUser();

      int total = 0, correct = 0;
      for (final s in statsBySubject.values) {
        total += s['total'] ?? 0;
        correct += s['correct'] ?? 0;
      }

      final studiedToday = user != null &&
          AppDateUtils.isSameDay(user.lastStudyDate, DateTime.now());

      emit(DashboardLoaded(
        totalQuestions: total,
        totalCorrect: correct,
        streak: user?.streak ?? 0,
        studiedToday: studiedToday,
        statsBySubject: statsBySubject,
      ));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
}
