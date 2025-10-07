import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/hierarchy.dart';
import '../../domain/usecases/hierarchy_usecases.dart';

part 'hierarchy_event.dart';
part 'hierarchy_state.dart';

@injectable
class HierarchyBloc extends Bloc<HierarchyEvent, HierarchyState> {
  final GetSystems getSystems;
  final GetStages getStages;
  final GetClassrooms getClassrooms;
  final GetTerms getTerms;
  final GetPaths getPaths;

  HierarchyBloc(
    this.getSystems,
    this.getStages,
    this.getClassrooms,
    this.getTerms,
    this.getPaths,
  ) : super(const HierarchyState.initial()) {
    on<LoadSystems>(_onLoadSystems);
    on<SystemSelected>(_onSystemSelected);
    on<StageSelected>(_onStageSelected);
    on<ClassroomSelected>(_onClassroomSelected);
    on<TermSelected>(_onTermSelected);
    on<PathSelected>(_onPathSelected);
    on<GoBackToSystems>(_onGoBackToSystems);
    on<GoBackToStages>(_onGoBackToStages);
    on<GoBackToClassrooms>(_onGoBackToClassrooms);
    on<GoBackToTerms>(_onGoBackToTerms);
    on<GoBackToPaths>(_onGoBackToPaths);
  }

  Future<void> _onLoadSystems(LoadSystems event, Emitter<HierarchyState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    final res = await getSystems();
    res.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (systems) => emit(state.copyWith(loading: false, systems: systems)),
    );
  }

  Future<void> _onSystemSelected(SystemSelected event, Emitter<HierarchyState> emit) async {
    emit(state.copyWith(selectedSystem: event.system, loading: true, error: null, stages: const []));
    
    // If the system already has stages, use them directly
    if (event.system.stages.isNotEmpty) {
      emit(state.copyWith(loading: false, stages: event.system.stages));
    } else {
      // Otherwise, fetch stages from API
      final res = await getStages(event.system.id);
      res.fold(
        (l) => emit(state.copyWith(loading: false, error: l.message)),
        (stages) => emit(state.copyWith(loading: false, stages: stages)),
      );
    }
  }

  Future<void> _onStageSelected(StageSelected event, Emitter<HierarchyState> emit) async {
    emit(state.copyWith(selectedStage: event.stage, loading: true, error: null, classrooms: const []));
    final res = await getClassrooms(event.stage.id);
    res.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (classrooms) => emit(state.copyWith(loading: false, classrooms: classrooms)),
    );
  }

  Future<void> _onClassroomSelected(ClassroomSelected event, Emitter<HierarchyState> emit) async {
    emit(state.copyWith(selectedClassroom: event.classroom, loading: true, error: null, terms: const [], paths: const []));
    final resTerms = await getTerms(event.classroom.id);
    final resPaths = await getPaths(event.classroom.id);
    resTerms.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (terms) => emit(state.copyWith(terms: terms)),
    );
    resPaths.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (paths) => emit(state.copyWith(loading: false, paths: paths)),
    );
  }

  void _onTermSelected(TermSelected event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(selectedTerm: event.term));
  }

  void _onPathSelected(PathSelected event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(selectedPath: event.path));
  }

  // Back navigation handlers
  void _onGoBackToSystems(GoBackToSystems event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(
      clearSelectedSystem: true,
      clearSelectedStage: true,
      clearSelectedClassroom: true,
      clearSelectedTerm: true,
      clearSelectedPath: true,
      stages: const [],
      classrooms: const [],
      terms: const [],
      paths: const [],
    ));
  }

  void _onGoBackToStages(GoBackToStages event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(
      clearSelectedStage: true,
      clearSelectedClassroom: true,
      clearSelectedTerm: true,
      clearSelectedPath: true,
      classrooms: const [],
      terms: const [],
      paths: const [],
    ));
  }

  void _onGoBackToClassrooms(GoBackToClassrooms event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(
      clearSelectedClassroom: true,
      clearSelectedTerm: true,
      clearSelectedPath: true,
      terms: const [],
      paths: const [],
    ));
  }

  void _onGoBackToTerms(GoBackToTerms event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(
      clearSelectedTerm: true,
      clearSelectedPath: true,
      paths: const [],
    ));
  }

  void _onGoBackToPaths(GoBackToPaths event, Emitter<HierarchyState> emit) {
    emit(state.copyWith(
      clearSelectedPath: true,
    ));
  }
}


