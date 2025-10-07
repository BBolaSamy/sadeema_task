import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/subjects/domain/entities/subject.dart';
import 'package:sadeema_task/features/subjects/domain/usecases/get_subjects.dart';
import 'package:sadeema_task/features/subjects/presentation/bloc/subjects_bloc.dart';

class _MockGetSubjects extends Mock implements GetSubjects {}

void main() {
  late _MockGetSubjects getSubjects;

  setUp(() {
    getSubjects = _MockGetSubjects();
  });

  blocTest<SubjectsBloc, SubjectsState>(
    'emits loading then data',
    build: () {
      when(() => getSubjects(childId: any(named: 'childId'), termId: any(named: 'termId'), pathId: any(named: 'pathId')))
          .thenAnswer((_) async => const Right([Subject(id: 1, name: 'Math')]));
      return SubjectsBloc(getSubjects);
    },
    act: (bloc) => bloc.add(const LoadSubjects(childId: 1, termId: 1, pathId: 1)),
    expect: () => [
      const SubjectsState(loading: true, error: null, subjects: []),
      const SubjectsState(loading: false, error: null, subjects: [Subject(id: 1, name: 'Math')]),
    ],
  );

  blocTest<SubjectsBloc, SubjectsState>(
    'emits error on failure',
    build: () {
      when(() => getSubjects(childId: any(named: 'childId'), termId: any(named: 'termId'), pathId: any(named: 'pathId')))
          .thenAnswer((_) async => const Left(ServerFailure('err')));
      return SubjectsBloc(getSubjects);
    },
    act: (bloc) => bloc.add(const LoadSubjects(childId: 1, termId: 1, pathId: 1)),
    expect: () => [
      const SubjectsState(loading: true, error: null, subjects: []),
      const SubjectsState(loading: false, error: 'err', subjects: []),
    ],
  );
}


