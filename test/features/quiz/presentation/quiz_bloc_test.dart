import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/features/quiz/domain/entities/question.dart';
import 'package:sadeema_task/features/quiz/domain/usecases/quiz_usecases.dart';
import 'package:sadeema_task/features/quiz/presentation/bloc/quiz_bloc.dart';

class _MockGetQuestions extends Mock implements GetQuestions {}
class _MockSubmitAnswer extends Mock implements SubmitAnswer {}

void main() {
  late _MockGetQuestions getQuestions;
  late _MockSubmitAnswer submitAnswer;

  setUp(() {
    getQuestions = _MockGetQuestions();
    submitAnswer = _MockSubmitAnswer();
  });

  final questions = [
    Question(id: 1, text: 'Q1', choices: const [Choice(id: 10, text: 'A', isCorrect: true), Choice(id: 11, text: 'B', isCorrect: false)]),
  ];

  blocTest<QuizBloc, QuizState>(
    'loads questions and handles correct answer',
    build: () {
      when(() => getQuestions(any())).thenAnswer((_) async => Right(questions));
      when(() => submitAnswer(answerTime: any(named: 'answerTime'), answerNum: any(named: 'answerNum'), questionId: any(named: 'questionId'), isLast: any(named: 'isLast')))
          .thenAnswer((_) async => const Right(true));
      return QuizBloc(getQuestions, submitAnswer);
    },
    act: (bloc) async {
      bloc.add(const LoadQuestions(1, perQuestionSeconds: 5));
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const SelectChoice(10));
      bloc.add(const SubmitCurrent(perQuestionSeconds: 5));
    },
    verify: (bloc) => expect(bloc.state.correctAnswers, 1),
  );
}


