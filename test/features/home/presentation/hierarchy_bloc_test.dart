import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/home/domain/entities/hierarchy.dart';
import 'package:sadeema_task/features/home/domain/usecases/hierarchy_usecases.dart';
import 'package:sadeema_task/features/home/presentation/bloc/hierarchy_bloc.dart';

class _MockGetSystems extends Mock implements GetSystems {}
class _MockGetStages extends Mock implements GetStages {}
class _MockGetClassrooms extends Mock implements GetClassrooms {}
class _MockGetTerms extends Mock implements GetTerms {}
class _MockGetPaths extends Mock implements GetPaths {}

void main() {
  late _MockGetSystems getSystems;
  late _MockGetStages getStages;
  late _MockGetClassrooms getClassrooms;
  late _MockGetTerms getTerms;
  late _MockGetPaths getPaths;
  late HierarchyBloc bloc;

  setUp(() {
    getSystems = _MockGetSystems();
    getStages = _MockGetStages();
    getClassrooms = _MockGetClassrooms();
    getTerms = _MockGetTerms();
    getPaths = _MockGetPaths();
    bloc = HierarchyBloc(getSystems, getStages, getClassrooms, getTerms, getPaths);
  });

  group('LoadSystems', () {
    blocTest<HierarchyBloc, HierarchyState>(
      'emits loading then systems',
      build: () {
        when(() => getSystems()).thenAnswer(
          (_) async => const Right([System(id: 1, name: 'System 1', stages: [])]),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadSystems()),
      expect: () => [
        const HierarchyState(
          loading: true,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
        const HierarchyState(
          loading: false,
          error: null,
          systems: [System(id: 1, name: 'System 1', stages: [])],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
      ],
    );

    blocTest<HierarchyBloc, HierarchyState>(
      'emits error on failure',
      build: () {
        when(() => getSystems()).thenAnswer(
          (_) async => const Left(NetworkFailure('Network error')),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadSystems()),
      expect: () => [
        const HierarchyState(
          loading: true,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
        const HierarchyState(
          loading: false,
          error: 'Network error',
          systems: [],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
      ],
    );
  });

  group('SystemSelected', () {
    blocTest<HierarchyBloc, HierarchyState>(
      'loads stages for selected system',
      build: () {
        when(() => getStages(any())).thenAnswer(
          (_) async => const Right([Stage(id: 1, name: 'Stage 1', systemId: 1)]),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const SystemSelected(System(id: 1, name: 'System 1', stages: []))),
      expect: () => [
        const HierarchyState(
          loading: true,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: System(id: 1, name: 'System 1', stages: []),
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
        const HierarchyState(
          loading: false,
          error: null,
          systems: [],
          stages: [Stage(id: 1, name: 'Stage 1', systemId: 1)],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: System(id: 1, name: 'System 1', stages: []),
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
        ),
      ],
    );
  });

  group('ClassroomSelected', () {
    blocTest<HierarchyBloc, HierarchyState>(
      'loads terms and paths for selected classroom',
      build: () {
        when(() => getTerms(any())).thenAnswer(
          (_) async => const Right([Term(
            id: 1, 
            name: 'Term 1',
            price: 354,
            termNum: 1,
            systemId: 1,
            stageId: 1,
            classroomId: 1,
            pathsCount: 0,
          )]),
        );
        when(() => getPaths(any())).thenAnswer(
          (_) async => const Right([PathTrack(id: 1, name: 'Path 1')]),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const ClassroomSelected(Classroom(
        id: 1, 
        name: 'Classroom 1',
        systemId: 1,
        stageId: 1,
        paths: [],
      ))),
      expect: () => [
        const HierarchyState(
          loading: true,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: Classroom(
            id: 1, 
            name: 'Classroom 1',
            systemId: 1,
            stageId: 1,
            paths: [],
          ),
          selectedTerm: null,
          selectedPath: null,
        ),
        const HierarchyState(
          loading: true,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [Term(
            id: 1, 
            name: 'Term 1',
            price: 354,
            termNum: 1,
            systemId: 1,
            stageId: 1,
            classroomId: 1,
            pathsCount: 0,
          )],
          paths: [],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: Classroom(
            id: 1, 
            name: 'Classroom 1',
            systemId: 1,
            stageId: 1,
            paths: [],
          ),
          selectedTerm: null,
          selectedPath: null,
        ),
        const HierarchyState(
          loading: false,
          error: null,
          systems: [],
          stages: [],
          classrooms: [],
          terms: [Term(
            id: 1, 
            name: 'Term 1',
            price: 354,
            termNum: 1,
            systemId: 1,
            stageId: 1,
            classroomId: 1,
            pathsCount: 0,
          )],
          paths: [PathTrack(id: 1, name: 'Path 1')],
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: Classroom(
            id: 1, 
            name: 'Classroom 1',
            systemId: 1,
            stageId: 1,
            paths: [],
          ),
          selectedTerm: null,
          selectedPath: null,
        ),
      ],
    );
  });
}
