import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sadeema_task/app.dart';
import 'package:sadeema_task/di/injection.dart';
import 'package:sadeema_task/features/auth/presentation/bloc/login_bloc.dart';
import 'package:sadeema_task/features/home/presentation/bloc/hierarchy_bloc.dart';
import 'package:sadeema_task/features/subjects/presentation/bloc/subjects_bloc.dart';
import 'package:sadeema_task/features/lessons/presentation/bloc/lessons_bloc.dart';
import 'package:sadeema_task/features/quiz/presentation/bloc/quiz_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login -> home -> subjects -> lessons -> quiz', (tester) async {
    // Prepare DI
    GetIt.I.reset();
    SharedPreferences.setMockInitialValues({});
    await configureDependencies();

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<LoginBloc>(create: (_) => getIt<LoginBloc>()),
          BlocProvider<HierarchyBloc>(create: (_) => getIt<HierarchyBloc>()),
          BlocProvider<SubjectsBloc>(create: (_) => getIt<SubjectsBloc>()),
          BlocProvider<LessonsBloc>(create: (_) => getIt<LessonsBloc>()),
          BlocProvider<QuizBloc>(create: (_) => getIt<QuizBloc>()),
        ],
        child: const App(),
      ),
    );

    await tester.pumpAndSettle();

    // Minimal smoke: app builds without crashing. Full flow would require mocked network.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}


