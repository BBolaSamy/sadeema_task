part of 'hierarchy_bloc.dart';

sealed class HierarchyEvent extends Equatable {
  const HierarchyEvent();
  @override
  List<Object?> get props => [];
}

class LoadSystems extends HierarchyEvent {
  const LoadSystems();
}

class SystemSelected extends HierarchyEvent {
  final System system;
  const SystemSelected(this.system);
  @override
  List<Object?> get props => [system];
}

class StageSelected extends HierarchyEvent {
  final Stage stage;
  const StageSelected(this.stage);
  @override
  List<Object?> get props => [stage];
}

class ClassroomSelected extends HierarchyEvent {
  final Classroom classroom;
  const ClassroomSelected(this.classroom);
  @override
  List<Object?> get props => [classroom];
}

class TermSelected extends HierarchyEvent {
  final Term term;
  const TermSelected(this.term);
  @override
  List<Object?> get props => [term];
}

class PathSelected extends HierarchyEvent {
  final PathTrack path;
  const PathSelected(this.path);
  @override
  List<Object?> get props => [path];
}

// Back navigation events
class GoBackToSystems extends HierarchyEvent {
  const GoBackToSystems();
}

class GoBackToStages extends HierarchyEvent {
  const GoBackToStages();
}

class GoBackToClassrooms extends HierarchyEvent {
  const GoBackToClassrooms();
}

class GoBackToTerms extends HierarchyEvent {
  const GoBackToTerms();
}

class GoBackToPaths extends HierarchyEvent {
  const GoBackToPaths();
}


