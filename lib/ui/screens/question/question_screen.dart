import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/subjects.dart';
import '../../../core/utils/date_utils.dart';
import '../../../logic/cubits/auth/auth_cubit.dart';
import '../../../logic/cubits/auth/auth_state.dart';
import '../../../logic/cubits/study/study_cubit.dart';
import '../../../logic/cubits/study/study_state.dart';
import '../../widgets/question_option_tile.dart';
import '../results/results_screen.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StudyCubit, StudyState>(
      listener: (context, state) {
        if (state is StudySessionComplete) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ResultsScreen()),
          );
        }
        if (state is StudyError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
              action: SnackBarAction(
                label: 'Voltar',
                onPressed: () => Navigator.pop(context),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is StudyLoading) return const _LoadingView();
        if (state is StudySessionActive) return _ActiveSession(state: state);
        return const _LoadingView();
      },
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Gerando questões com IA...',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Criando perguntas no estilo FGV',
              style: TextStyle(color: Colors.grey[400], fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveSession extends StatelessWidget {
  final StudySessionActive state;
  const _ActiveSession({required this.state});

  @override
  Widget build(BuildContext context) {
    final sub = AppSubjects.findById(state.subjectId);
    final q = state.currentQuestion;
    final progress = (state.currentIndex + (state.isConfirmed ? 1 : 0)) /
        state.totalQuestions;

    return Scaffold(
      appBar: AppBar(
        title: Text(sub?.name ?? ''),
        backgroundColor: sub?.color ?? const Color(0xFF1D4ED8),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            context.read<StudyCubit>().resetSession();
            Navigator.pop(context);
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${state.currentIndex + 1}/${state.totalQuestions}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barra de progresso
          LinearProgressIndicator(
            value: progress,
            backgroundColor: const Color(0xFFE2E8F0),
            valueColor: AlwaysStoppedAnimation(sub?.color ?? const Color(0xFF1D4ED8)),
            minHeight: 4,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timer + badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: sub?.background,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(sub?.icon, color: sub?.color, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              state.mode == 'ai' ? '✨ IA' : '📋 Banco',
                              style: TextStyle(
                                  color: sub?.color,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '⏱ ${AppDateUtils.formatDuration(state.elapsedSecs)}',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Enunciado
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        q.question,
                        style: const TextStyle(fontSize: 14, height: 1.75),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Opções
                  ...List.generate(q.options.length, (i) {
                    final optState = state.isConfirmed
                        ? (i == q.correct
                            ? OptionState.correct
                            : i == state.selectedOption
                                ? OptionState.incorrect
                                : OptionState.idle)
                        : (i == state.selectedOption
                            ? OptionState.selected
                            : OptionState.idle);

                    return QuestionOptionTile(
                      index: i,
                      text: q.options[i],
                      state: optState,
                      subjectColor: sub?.color ?? const Color(0xFF1D4ED8),
                      subjectBg: sub?.background ?? const Color(0xFFDBEAFE),
                      onTap: () =>
                          context.read<StudyCubit>().selectOption(i),
                    );
                  }),
                  // Explicação
                  if (state.isConfirmed && q.explanation.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        border: Border(
                          left: BorderSide(
                              color: sub?.color ?? const Color(0xFF1D4ED8),
                              width: 3),
                        ),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EXPLICAÇÃO',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: sub?.color,
                                letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            q.explanation,
                            style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF475569),
                                height: 1.7),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 80), // Espaço para o botão flutuante
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _buildActionButton(context, state, sub),
        ),
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context, StudySessionActive state, SubjectData? sub) {
    if (!state.isConfirmed) {
      return FilledButton(
        onPressed: state.selectedOption != null
            ? context.read<StudyCubit>().confirmAnswer
            : null,
        style: FilledButton.styleFrom(
          backgroundColor: sub?.color ?? const Color(0xFF1D4ED8),
          minimumSize: const Size(double.infinity, 52),
        ),
        child: const Text('Confirmar resposta'),
      );
    }

    final authState = context.read<AuthCubit>().state;
    final userId = authState is AuthAuthenticated ? authState.user.id : '';

    return FilledButton(
      onPressed: () =>
          context.read<StudyCubit>().nextQuestion(userId),
      style: FilledButton.styleFrom(
        backgroundColor: sub?.color ?? const Color(0xFF1D4ED8),
        minimumSize: const Size(double.infinity, 52),
      ),
      child: Text(
          state.isLastQuestion ? 'Ver resultado' : 'Próxima questão →'),
    );
  }
}
