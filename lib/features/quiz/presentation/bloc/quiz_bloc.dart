import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/question.dart';
import '../../domain/usecases/quiz_usecases.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

@injectable
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final GetQuestions _getQuestions;
  final SubmitAnswer _submitAnswer;
  Timer? _timer;

  QuizBloc(this._getQuestions, this._submitAnswer) : super(const QuizState.initial()) {
    on<LoadQuestions>(_onLoad);
    on<SelectChoice>(_onSelectChoice);
    on<SubmitCurrent>(_onSubmitCurrent);
    on<NextQuestion>(_onNextQuestion);
    on<_Tick>(_onTick);
  }

  Future<void> _onLoad(LoadQuestions event, Emitter<QuizState> emit) async {
    emit(state.copyWith(loading: true, error: null, attemptsLeft: 3, currentIndex: 0, selectedChoiceId: null));
    final res = await _getQuestions(event.lessonId);
    res.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (questions) {
        emit(state.copyWith(loading: false, questions: questions, timeLeft: event.perQuestionSeconds));
        _startTimer(event.perQuestionSeconds);
      },
    );
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(const _Tick());
    });
  }

  void _onTick(_Tick event, Emitter<QuizState> emit) {
    if (state.timeLeft <= 0) return;
    emit(state.copyWith(timeLeft: state.timeLeft - 1));
  }

  void _onSelectChoice(SelectChoice event, Emitter<QuizState> emit) {
    emit(state.copyWith(selectedChoiceId: event.choiceId));
  }

  Future<void> _onSubmitCurrent(SubmitCurrent event, Emitter<QuizState> emit) async {
    final question = state.questions[state.currentIndex];
    final selected = state.selectedChoiceId;
    if (selected == null) return;
    final isCorrect = question.choices.firstWhere((c) => c.id == selected).isCorrect;
    final isLast = state.currentIndex == state.questions.length - 1;
    final elapsed = event.perQuestionSeconds - state.timeLeft;
    await _submitAnswer(answerTime: elapsed, answerNum: selected, questionId: question.id, isLast: isLast);

    if (isCorrect) {
      emit(state.copyWith(correctAnswers: state.correctAnswers + 1, feedback: true));
    } else {
      final attempts = state.attemptsLeft - 1;
      if (attempts <= 0) {
        emit(state.copyWith(attemptsLeft: 0, locked: true, feedback: false, showExplanation: true));
        return;
      }
      emit(state.copyWith(attemptsLeft: attempts, feedback: false));
    }
  }

  void _onNextQuestion(NextQuestion event, Emitter<QuizState> emit) {
    if (state.currentIndex >= state.questions.length - 1) {
      _timer?.cancel();
      emit(state.copyWith(completed: true));
      return;
    }
    emit(state.copyWith(
      currentIndex: state.currentIndex + 1,
      selectedChoiceId: null,
      attemptsLeft: 3,
      feedback: null,
      showExplanation: false,
      timeLeft: event.perQuestionSeconds,
    ));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}


