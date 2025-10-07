import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/question.dart';
import '../repositories/quiz_repository.dart';

@injectable
class GetQuestions {
  final QuizRepository repo;
  GetQuestions(this.repo);
  Future<Either<Failure, List<Question>>> call(int lessonId) => repo.getQuestions(lessonId);
}

@injectable
class SubmitAnswer {
  final QuizRepository repo;
  SubmitAnswer(this.repo);
  Future<Either<Failure, bool>> call({required int answerTime, required int answerNum, required int questionId, required bool isLast}) =>
      repo.submitAnswer(answerTime: answerTime, answerNum: answerNum, questionId: questionId, isLast: isLast);
}


