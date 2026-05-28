import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/subjects.dart';
import '../../../core/utils/date_utils.dart';
import '../../../logic/cubits/auth/auth_cubit.dart';
import '../../../logic/cubits/auth/auth_state.dart';
import '../../../logic/cubits/dashboard/dashboard_cubit.dart';
import '../../../logic/cubits/dashboard/dashboard_state.dart';
import '../../widgets/countdown_card.dart';
import '../../widgets/stats_row.dart';
import '../subjects/subjects_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static final _examDate = DateTime(2026, 8, 2);

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  void _loadDashboard() {
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      context.read<DashboardCubit>().load(authState.user.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ConcursaApp'),
        actions: [
          BlocBuilder<AuthCubit, AuthState>(
            builder: (_, state) {
              if (state is AuthAuthenticated) {
                return Row(
                  children: [
                    Text('🔥 ${state.user.streak}',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      tooltip: 'Sair',
                      onPressed: () => context.read<AuthCubit>().signOut(),
                    ),
                  ],
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => _loadDashboard(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<AuthCubit, AuthState>(
                builder: (_, state) {
                  if (state is AuthAuthenticated) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Olá, ${state.user.name.split(' ').first} 👋',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
              CountdownCard(daysLeft: AppDateUtils.daysUntil(_examDate)),
              const SizedBox(height: 12),
              BlocBuilder<DashboardCubit, DashboardState>(
                builder: (_, state) {
                  if (state is DashboardLoaded) {
                    return StatsRow(
                      totalQuestions: state.totalQuestions,
                      accuracyPercent: state.globalAccuracyPercent,
                      studiedToday: state.studiedToday,
                    );
                  }
                  return const StatsRow(
                    totalQuestions: 0,
                    accuracyPercent: 0,
                    studiedToday: false,
                  );
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SubjectsScreen()),
                  ).then((_) => _loadDashboard()),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Estudar agora'),
                ),
              ),
              const SizedBox(height: 24),
              BlocBuilder<DashboardCubit, DashboardState>(
                builder: (_, state) {
                  if (state is DashboardLoaded &&
                      state.statsBySubject.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PROGRESSO POR MATÉRIA',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.7,
                              color: Color(0xFF94A3B8)),
                        ),
                        const SizedBox(height: 12),
                        ...AppSubjects.all.map((sub) {
                          final s = state.statsBySubject[sub.id];
                          if (s == null) return const SizedBox();
                          final total = s['total'] ?? 0;
                          final correct = s['correct'] ?? 0;
                          final pct = total > 0
                              ? (correct / total * 100).round()
                              : 0;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(sub.name,
                                        style: const TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF475569))),
                                    Text('$pct% · ${total}q',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: sub.color)),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(3),
                                  child: LinearProgressIndicator(
                                    value: pct / 100,
                                    backgroundColor: const Color(0xFFF1F5F9),
                                    valueColor:
                                        AlwaysStoppedAnimation(sub.color),
                                    minHeight: 5,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    );
                  }
                  if (state is DashboardLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return const _EmptyState();
                },
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            Text('🎯', style: TextStyle(fontSize: 48)),
            SizedBox(height: 12),
            Text('Nenhuma questão respondida ainda.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF94A3B8))),
            Text('Comece agora para ver seu progresso!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }
}
