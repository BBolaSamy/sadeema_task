part of 'lessons_bloc.dart';

sealed class LessonsEvent extends Equatable {
  const LessonsEvent();
  @override
  List<Object?> get props => [];
}

class LoadLessons extends LessonsEvent {
  final int subjectId;
  const LoadLessons(this.subjectId);
  @override
  List<Object?> get props => [subjectId];
}


