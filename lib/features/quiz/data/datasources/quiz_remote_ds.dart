import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/endpoints.dart';

abstract class QuizRemoteDataSource {
  Future<Response> getQuestions(int lessonId);
  Future<Response> submitAnswer({required int answerTime, required int answerNum, required int questionId, required bool isLast});
}

@LazySingleton(as: QuizRemoteDataSource)
class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final Dio _dio;
  QuizRemoteDataSourceImpl(this._dio);

  @override
  Future<Response> getQuestions(int lessonId) => _dio.post(Endpoints.lessonQuestions, data: {'lesson_id': lessonId});

  @override
  Future<Response> submitAnswer({required int answerTime, required int answerNum, required int questionId, required bool isLast}) =>
      _dio.post(Endpoints.submitAnswer, data: {
        'answer_time': answerTime,
        'answer_num': answerNum,
        'question_id': questionId,
        'is_last': isLast,
      });
}


