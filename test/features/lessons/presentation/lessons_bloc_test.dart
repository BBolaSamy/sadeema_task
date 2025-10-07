import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/lessons/domain/entities/lesson.dart';
import 'package:sadeema_task/features/lessons/domain/usecases/get_lessons.dart';
import 'package:sadeema_task/features/lessons/presentation/bloc/lessons_bloc.dart';

class _MockGetLessons extends Mock implements GetLessons {}

void main() {
  late _MockGetLessons getLessons;

  setUp(() {
    getLessons = _MockGetLessons();
  });

  blocTest<LessonsBloc, LessonsState>(
    'emits loading then lessons',
    build: () {
      when(() => getLessons(any())).thenAnswer(
        (_) async => const Right([
          Lesson(id: 1, title: 'Lesson 1', description: 'First lesson', progress: 0.5),
          Lesson(id: 2, title: 'Lesson 2', description: 'Second lesson', progress: 0.8),
        ]),
      );
      return LessonsBloc(getLessons);
    },
    act: (bloc) => bloc.add(const LoadLessons(1)),
    expect: () => [
      const LessonsState(loading: true, error: null, lessons: []),
      const LessonsState(
        loading: false,
        error: null,
        lessons: [
          Lesson(id: 1, title: 'Lesson 1', description: 'First lesson', progress: 0.5),
          Lesson(id: 2, title: 'Lesson 2', description: 'Second lesson', progress: 0.8),
        ],
      ),
    ],
  );

  blocTest<LessonsBloc, LessonsState>(
    'emits error on failure',
    build: () {
      when(() => getLessons(any())).thenAnswer(
        (_) async => const Left(ServerFailure('Server error')),
      );
      return LessonsBloc(getLessons);
    },
    act: (bloc) => bloc.add(const LoadLessons(1)),
    expect: () => [
      const LessonsState(loading: true, error: null, lessons: []),
      const LessonsState(loading: false, error: 'Server error', lessons: []),
    ],
  );
}
