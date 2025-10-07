import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/question.dart';

abstract class QuizRepository {
  Future<Either<Failure, List<Question>>> getQuestions(int lessonId);
  Future<Either<Failure, bool>> submitAnswer({required int answerTime, required int answerNum, required int questionId, required bool isLast});
}


