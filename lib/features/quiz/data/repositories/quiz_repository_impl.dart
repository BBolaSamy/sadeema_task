import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasources/quiz_remote_ds.dart';

@LazySingleton(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource _remote;
  QuizRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Question>>> getQuestions(int lessonId) async {
    try {
      final res = await _remote.getQuestions(lessonId);
      final list = (res.data as List).map((e) {
        final map = e as Map<String, dynamic>;
        final id = map['id'] as int;
        final text = (map['text'] ?? map['question'] ?? '').toString();
        final image = map['image'] as String?;
        final explanation = map['explanation'] as String?;
        final choices = (map['choices'] as List? ?? [])
            .map((c) => Choice(id: c['id'] as int, text: (c['text'] ?? c['answer']).toString(), isCorrect: (c['is_correct'] ?? false) as bool))
            .toList();
        return Question(id: id, text: text, imageUrl: image, choices: choices, explanation: explanation);
      }).toList();
      return Right(list);
    } on DioException {
      return const Left(NetworkFailure('Network error'));
    } catch (_) {
      return const Left(UnknownFailure('Unknown error'));
    }
  }

  @override
  Future<Either<Failure, bool>> submitAnswer({required int answerTime, required int answerNum, required int questionId, required bool isLast}) async {
    try {
      await _remote.submitAnswer(answerTime: answerTime, answerNum: answerNum, questionId: questionId, isLast: isLast);
      return const Right(true);
    } on DioException {
      return const Left(NetworkFailure('Network error'));
    } catch (_) {
      return const Left(UnknownFailure('Unknown error'));
    }
  }
}


