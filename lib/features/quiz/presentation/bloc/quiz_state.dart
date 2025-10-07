part of 'quiz_bloc.dart';

class QuizState extends Equatable {
  final bool loading;
  final String? error;
  final List<Question> questions;
  final int currentIndex;
  final int? selectedChoiceId;
  final int attemptsLeft;
  final bool locked;
  final bool? feedback; // true correct, false incorrect, null none
  final bool showExplanation;
  final int timeLeft;
  final int correctAnswers;
  final bool completed;

  const QuizState({
    required this.loading,
    required this.error,
    required this.questions,
    required this.currentIndex,
    required this.selectedChoiceId,
    required this.attemptsLeft,
    required this.locked,
    required this.feedback,
    required this.showExplanation,
    required this.timeLeft,
    required this.correctAnswers,
    required this.completed,
  });

  const QuizState.initial()
      : loading = false,
        error = null,
        questions = const [],
        currentIndex = 0,
        selectedChoiceId = null,
        attemptsLeft = 3,
        locked = false,
        feedback = null,
        showExplanation = false,
        timeLeft = 30,
        correctAnswers = 0,
        completed = false;

  QuizState copyWith({
    bool? loading,
    String? error,
    List<Question>? questions,
    int? currentIndex,
    int? selectedChoiceId,
    int? attemptsLeft,
    bool? locked,
    bool? feedback,
    bool? showExplanation,
    int? timeLeft,
    int? correctAnswers,
    bool? completed,
  }) =>
      QuizState(
        loading: loading ?? this.loading,
        error: error,
        questions: questions ?? this.questions,
        currentIndex: currentIndex ?? this.currentIndex,
        selectedChoiceId: selectedChoiceId ?? this.selectedChoiceId,
        attemptsLeft: attemptsLeft ?? this.attemptsLeft,
        locked: locked ?? this.locked,
        feedback: feedback,
        showExplanation: showExplanation ?? this.showExplanation,
        timeLeft: timeLeft ?? this.timeLeft,
        correctAnswers: correctAnswers ?? this.correctAnswers,
        completed: completed ?? this.completed,
      );

  @override
  List<Object?> get props => [
        loading,
        error,
        questions,
        currentIndex,
        selectedChoiceId,
        attemptsLeft,
        locked,
        feedback,
        showExplanation,
        timeLeft,
        correctAnswers,
        completed,
      ];
}


