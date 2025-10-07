import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/home/presentation/pages/kids_home_page.dart';
import 'features/subjects/presentation/bloc/subjects_bloc.dart';
import 'features/subjects/presentation/pages/kids_subjects_page.dart';
import 'features/lessons/presentation/pages/kids_lessons_page.dart';
import 'features/quiz/presentation/pages/kids_quiz_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // Start authentication check when app builds
        if (state is AuthInitial) {
          context.read<AuthBloc>().add(const AuthStarted());
        }

        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Taseese Education',
          theme: AppTheme.light,
          routerConfig: _createRouter(context),
        );
      },
    );
  }

  static GoRouter _createRouter(BuildContext context) {
    return GoRouter(
      initialLocation: '/login',
      redirect: (context, state) {
        final authState = context.read<AuthBloc>().state;
        
        // If loading, stay on current route
        if (authState is AuthLoading) {
          return null;
        }
        
        // If authenticated and on login page, redirect to home
        if (authState is AuthAuthenticated && state.uri.path == '/login') {
          return '/home';
        }
        
        // If not authenticated and not on login page, redirect to login
        if (authState is AuthUnauthenticated && state.uri.path != '/login') {
          return '/login';
        }
        
        return null; // No redirect needed
      },
      routes: <RouteBase>[
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
              child: const KidsHomePage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      ),
      GoRoute(
        path: '/subjects',
        pageBuilder: (context, state) {
          final params = state.uri.queryParameters;
          final childId = int.parse(params['childId'] ?? '0');
          final termId = int.parse(params['termId'] ?? '0');
          final pathId = int.parse(params['pathId'] ?? '0');
          context.read<SubjectsBloc>().add(
            LoadSubjects(childId: childId, termId: termId, pathId: pathId),
          );
          return CustomTransitionPage(
            key: state.pageKey,
                child: KidsSubjectsPage(
                  childId: childId,
                  termId: termId,
                  pathId: pathId,
                ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          );
        },
      ),
      GoRoute(
        path: '/lessons',
        pageBuilder: (context, state) {
          final subjectId = int.parse(
            state.uri.queryParameters['subjectId'] ?? '0',
          );
          return CustomTransitionPage(
            key: state.pageKey,
                child: KidsLessonsPage(subjectId: subjectId),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          );
        },
      ),
      GoRoute(
        path: '/quiz',
        pageBuilder: (context, state) {
          final lessonId = int.parse(
            state.uri.queryParameters['lessonId'] ?? '0',
          );
          return CustomTransitionPage(
            key: state.pageKey,
                child: KidsQuizPage(lessonId: lessonId),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
          );
        },
      ),
      // Additional nested routes can be added here
    ],
  );
  }
}
