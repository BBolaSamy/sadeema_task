part of 'subjects_bloc.dart';

sealed class SubjectsEvent extends Equatable {
  const SubjectsEvent();
  @override
  List<Object?> get props => [];
}

class LoadSubjects extends SubjectsEvent {
  final int childId;
  final int termId;
  final int pathId;
  const LoadSubjects({required this.childId, required this.termId, required this.pathId});
  @override
  List<Object?> get props => [childId, termId, pathId];
}


