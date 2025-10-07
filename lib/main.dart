import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'di/injection.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/login_bloc.dart';
import 'features/home/presentation/bloc/hierarchy_bloc.dart';
import 'features/subjects/presentation/bloc/subjects_bloc.dart';
import 'features/lessons/presentation/bloc/lessons_bloc.dart';
import 'features/quiz/presentation/bloc/quiz_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // Firebase initialization failed, but app can still work without FCM
    print('Firebase initialization failed: $e');
  }
  
  await configureDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => getIt<AuthBloc>()),
        BlocProvider<LoginBloc>(create: (_) => getIt<LoginBloc>()),
        BlocProvider<HierarchyBloc>(create: (_) => getIt<HierarchyBloc>()),
        BlocProvider<SubjectsBloc>(create: (_) => getIt<SubjectsBloc>()),
        BlocProvider<LessonsBloc>(create: (_) => getIt<LessonsBloc>()),
        BlocProvider<QuizBloc>(create: (_) => getIt<QuizBloc>()),
      ],
      child: const App(),
    ),
  );
}
