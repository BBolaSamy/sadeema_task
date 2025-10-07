part of 'lessons_bloc.dart';

class LessonsState extends Equatable {
  final bool loading;
  final String? error;
  final List<Lesson> lessons;

  const LessonsState({required this.loading, required this.error, required this.lessons});

  const LessonsState.initial()
      : loading = false,
        error = null,
        lessons = const [];

  LessonsState copyWith({bool? loading, String? error, List<Lesson>? lessons}) => LessonsState(
        loading: loading ?? this.loading,
        error: error,
        lessons: lessons ?? this.lessons,
      );

  @override
  List<Object?> get props => [loading, error, lessons];
}


