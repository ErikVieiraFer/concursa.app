import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/subjects.dart';
import '../../../logic/cubits/dashboard/dashboard_cubit.dart';
import '../../../logic/cubits/dashboard/dashboard_state.dart';
import '../../../logic/cubits/study/study_cubit.dart';
import '../../widgets/subject_card.dart';
import '../question/question_screen.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  void _start(BuildContext context, String subjectId, bool useAI) {
    final cubit = context.read<StudyCubit>();
    if (useAI) {
      cubit.startAISession(subjectId);
    } else {
      cubit.startBankSession(subjectId);
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const QuestionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escolha a matéria')),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, dashState) {
          final stats = dashState is DashboardLoaded
              ? dashState.statsBySubject
              : <String, Map<String, int>>{};

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: AppSubjects.all.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final sub = AppSubjects.all[i];
              final s = stats[sub.id];
              return SubjectCard(
                subject: sub,
                totalAnswered: s?['total'],
                totalCorrect: s?['correct'],
                onBankTap: () => _start(context, sub.id, false),
                onAITap: () => _start(context, sub.id, true),
              );
            },
          );
        },
      ),
    );
  }
}
