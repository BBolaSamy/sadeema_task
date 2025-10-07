import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/quiz/data/datasources/quiz_remote_ds.dart';
import 'package:sadeema_task/features/quiz/data/repositories/quiz_repository_impl.dart';

class _MockQuizRemoteDataSource extends Mock implements QuizRemoteDataSource {}

void main() {
  late _MockQuizRemoteDataSource remoteDataSource;
  late QuizRepositoryImpl repository;

  setUp(() {
    remoteDataSource = _MockQuizRemoteDataSource();
    repository = QuizRepositoryImpl(remoteDataSource);
  });

  group('getQuestions', () {
    test('returns questions on successful response', () async {
      // Arrange
      when(() => remoteDataSource.getQuestions(any())).thenAnswer(
        (_) async => Response(
          data: [
            {
              'id': 1,
              'text': 'What is 2+2?',
              'image': 'https://example.com/question.jpg',
              'explanation': 'Basic addition',
              'choices': [
                {'id': 1, 'text': '3', 'is_correct': false},
                {'id': 2, 'text': '4', 'is_correct': true},
                {'id': 3, 'text': '5', 'is_correct': false},
              ]
            }
          ],
          requestOptions: RequestOptions(path: '/api/lessons/questions'),
        ),
      );

      // Act
      final result = await repository.getQuestions(1);

      // Assert
      expect(result.isRight, true);
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (questions) {
          expect(questions.length, 1);
          expect(questions.first.id, 1);
          expect(questions.first.text, 'What is 2+2?');
          expect(questions.first.imageUrl, 'https://example.com/question.jpg');
          expect(questions.first.explanation, 'Basic addition');
          expect(questions.first.choices.length, 3);
          expect(questions.first.choices[1].isCorrect, true);
        },
      );
    });

    test('returns NetworkFailure on DioException', () async {
      // Arrange
      when(() => remoteDataSource.getQuestions(any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/lessons/questions'),
          type: DioExceptionType.connectionError,
        ),
      );

      // Act
      final result = await repository.getQuestions(1);

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (questions) => fail('Expected failure but got success: $questions'),
      );
    });
  });

  group('submitAnswer', () {
    test('returns true on successful submission', () async {
      // Arrange
      when(() => remoteDataSource.submitAnswer(
        answerTime: any(named: 'answerTime'),
        answerNum: any(named: 'answerNum'),
        questionId: any(named: 'questionId'),
        isLast: any(named: 'isLast'),
      )).thenAnswer(
        (_) async => Response(
          data: {'success': true},
          requestOptions: RequestOptions(path: '/api/add/lesson/question/answer'),
        ),
      );

      // Act
      final result = await repository.submitAnswer(
        answerTime: 30,
        answerNum: 1,
        questionId: 1,
        isLast: false,
      );

      // Assert
      expect(result.isRight, true);
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (success) => expect(success, true),
      );
    });

    test('returns NetworkFailure on DioException', () async {
      // Arrange
      when(() => remoteDataSource.submitAnswer(
        answerTime: any(named: 'answerTime'),
        answerNum: any(named: 'answerNum'),
        questionId: any(named: 'questionId'),
        isLast: any(named: 'isLast'),
      )).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/add/lesson/question/answer'),
          type: DioExceptionType.connectionError,
        ),
      );

      // Act
      final result = await repository.submitAnswer(
        answerTime: 30,
        answerNum: 1,
        questionId: 1,
        isLast: false,
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (success) => fail('Expected failure but got success: $success'),
      );
    });
  });
}
