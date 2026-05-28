import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/firestore_datasource.dart';
import 'data/datasources/local_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/question_repository_impl.dart';
import 'data/repositories/session_repository_impl.dart';
import 'logic/cubits/auth/auth_cubit.dart';
import 'logic/cubits/auth/auth_state.dart';
import 'logic/cubits/dashboard/dashboard_cubit.dart';
import 'logic/cubits/study/study_cubit.dart';
import 'ui/screens/auth/auth_screen.dart';
import 'ui/screens/dashboard/dashboard_screen.dart';

class ConcursaApp extends StatelessWidget {
  const ConcursaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ─── Datasources ─────────────────────────────────
    final firestoreDs = FirestoreDataSource();
    final localDs = LocalDataSource();

    // ─── Repositories (Dependency Injection via constructor) ─
    final authRepo = AuthRepositoryImpl(firestoreDs);
    final sessionRepo = SessionRepositoryImpl(firestoreDs);
    final questionRepo = QuestionRepositoryImpl(firestoreDs, localDs);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(authRepo)),
        BlocProvider(
          create: (ctx) => DashboardCubit(sessionRepo, authRepo),
        ),
        BlocProvider(create: (_) => StudyCubit(questionRepo, sessionRepo)),
      ],
      child: MaterialApp(
        title: 'ConcursaApp',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        debugShowCheckedModeBanner: false,
        home: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) return const DashboardScreen();
            if (state is AuthUnauthenticated) return const AuthScreen();
            // AuthInitial / AuthLoading
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
