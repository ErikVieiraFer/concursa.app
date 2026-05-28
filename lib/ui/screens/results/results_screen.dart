import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/subjects.dart';
import '../../../core/utils/date_utils.dart';
import '../../../logic/cubits/study/study_cubit.dart';
import '../../../logic/cubits/study/study_state.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  Color _gradeColor(int pct) => pct >= 60
      ? const Color(0xFF15803D)
      : pct >= 40
          ? const Color(0xFFB45309)
          : const Color(0xFFB91C1C);

  String _gradeText(int pct) => pct >= 80
      ? 'Excelente! 🎉'
      : pct >= 60
          ? 'Bom trabalho! 👍'
          : pct >= 40
              ? 'Continue praticando 📖'
              : 'Precisa estudar mais 💪';

  @override
  Widget build(BuildContext context) {
    final state = context.read<StudyCubit>().state as StudySessionComplete;
    final sub = AppSubjects.findById(state.subjectId);
    final pct = state.accuracyPercent;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                child: Column(
                  children: [
                    Text(pct >= 60 ? '🎉' : '📚',
                        style: const TextStyle(fontSize: 48)),
                    const SizedBox(height: 12),
                    Text(
                      '${state.correctAnswers}/${state.totalQuestions}',
                      style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: _gradeColor(pct)),
                    ),
                    Text(_gradeText(pct),
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _gradeColor(pct))),
                    const SizedBox(height: 4),
                    Text('$pct% de acerto · ${sub?.name}',
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF64748B))),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: pct / 100,
                        backgroundColor: const Color(0xFFF1F5F9),
                        valueColor: AlwaysStoppedAnimation(_gradeColor(pct)),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Grid de acertos
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: state.answers.asMap().entries.map((e) {
                        final ok = e.value;
                        return Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: ok
                                ? const Color(0xFFDCFCE7)
                                : const Color(0xFFFEE2E2),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              ok ? Icons.check : Icons.close,
                              size: 16,
                              color: ok
                                  ? const Color(0xFF15803D)
                                  : const Color(0xFFB91C1C),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '⏱ ${AppDateUtils.formatDuration(state.durationSecs)} estudados',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF94A3B8)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                context
                    .read<StudyCubit>()
                    .startBankSession(state.subjectId);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.replay),
              label: const Text('Praticar mais (banco)'),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () {
                context.read<StudyCubit>().startAISession(state.subjectId);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Gerar novas questões com IA'),
              style: FilledButton.styleFrom(
                backgroundColor: sub?.background,
                foregroundColor: sub?.color,
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                context.read<StudyCubit>().resetSession();
                Navigator.of(context).popUntil((r) => r.isFirst);
              },
              child: const Text('Voltar ao início'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
