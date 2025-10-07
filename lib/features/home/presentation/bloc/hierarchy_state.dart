part of 'hierarchy_bloc.dart';

class HierarchyState extends Equatable {
  final bool loading;
  final String? error;
  final List<System> systems;
  final List<Stage> stages;
  final List<Classroom> classrooms;
  final List<Term> terms;
  final List<PathTrack> paths;
  final System? selectedSystem;
  final Stage? selectedStage;
  final Classroom? selectedClassroom;
  final Term? selectedTerm;
  final PathTrack? selectedPath;

  const HierarchyState({
    required this.loading,
    required this.error,
    required this.systems,
    required this.stages,
    required this.classrooms,
    required this.terms,
    required this.paths,
    required this.selectedSystem,
    required this.selectedStage,
    required this.selectedClassroom,
    required this.selectedTerm,
    required this.selectedPath,
  });

  const HierarchyState.initial()
      : loading = false,
        error = null,
        systems = const [],
        stages = const [],
        classrooms = const [],
        terms = const [],
        paths = const [],
        selectedSystem = null,
        selectedStage = null,
        selectedClassroom = null,
        selectedTerm = null,
        selectedPath = null;

  HierarchyState copyWith({
    bool? loading,
    String? error,
    List<System>? systems,
    List<Stage>? stages,
    List<Classroom>? classrooms,
    List<Term>? terms,
    List<PathTrack>? paths,
    System? selectedSystem,
    Stage? selectedStage,
    Classroom? selectedClassroom,
    Term? selectedTerm,
    PathTrack? selectedPath,
    bool clearSelectedSystem = false,
    bool clearSelectedStage = false,
    bool clearSelectedClassroom = false,
    bool clearSelectedTerm = false,
    bool clearSelectedPath = false,
  }) {
    return HierarchyState(
      loading: loading ?? this.loading,
      error: error,
      systems: systems ?? this.systems,
      stages: stages ?? this.stages,
      classrooms: classrooms ?? this.classrooms,
      terms: terms ?? this.terms,
      paths: paths ?? this.paths,
      selectedSystem: clearSelectedSystem ? null : (selectedSystem ?? this.selectedSystem),
      selectedStage: clearSelectedStage ? null : (selectedStage ?? this.selectedStage),
      selectedClassroom: clearSelectedClassroom ? null : (selectedClassroom ?? this.selectedClassroom),
      selectedTerm: clearSelectedTerm ? null : (selectedTerm ?? this.selectedTerm),
      selectedPath: clearSelectedPath ? null : (selectedPath ?? this.selectedPath),
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        systems,
        stages,
        classrooms,
        terms,
        paths,
        selectedSystem,
        selectedStage,
        selectedClassroom,
        selectedTerm,
        selectedPath,
      ];
}


