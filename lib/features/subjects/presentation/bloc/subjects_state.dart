part of 'subjects_bloc.dart';

class SubjectsState extends Equatable {
  final bool loading;
  final String? error;
  final List<Subject> subjects;

  const SubjectsState({required this.loading, required this.error, required this.subjects});

  const SubjectsState.initial()
      : loading = false,
        error = null,
        subjects = const [];

  SubjectsState copyWith({bool? loading, String? error, List<Subject>? subjects}) => SubjectsState(
        loading: loading ?? this.loading,
        error: error,
        subjects: subjects ?? this.subjects,
      );

  @override
  List<Object?> get props => [loading, error, subjects];
}


