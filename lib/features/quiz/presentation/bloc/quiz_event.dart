part of 'quiz_bloc.dart';

sealed class QuizEvent extends Equatable {
  const QuizEvent();
  @override
  List<Object?> get props => [];
}

class LoadQuestions extends QuizEvent {
  final int lessonId;
  final int perQuestionSeconds;
  const LoadQuestions(this.lessonId, {this.perQuestionSeconds = 30});
  @override
  List<Object?> get props => [lessonId, perQuestionSeconds];
}

class SelectChoice extends QuizEvent {
  final int choiceId;
  const SelectChoice(this.choiceId);
  @override
  List<Object?> get props => [choiceId];
}

class SubmitCurrent extends QuizEvent {
  final int perQuestionSeconds;
  const SubmitCurrent({this.perQuestionSeconds = 30});
}

class NextQuestion extends QuizEvent {
  final int perQuestionSeconds;
  const NextQuestion({this.perQuestionSeconds = 30});
}

class _Tick extends QuizEvent {
  const _Tick();
}


