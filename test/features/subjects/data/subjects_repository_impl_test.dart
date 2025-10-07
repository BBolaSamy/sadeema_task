import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/subjects/data/datasources/subjects_remote_ds.dart';
import 'package:sadeema_task/features/subjects/data/repositories/subjects_repository_impl.dart';

class _MockSubjectsRemoteDataSource extends Mock implements SubjectsRemoteDataSource {}

void main() {
  late _MockSubjectsRemoteDataSource remoteDataSource;
  late SubjectsRepositoryImpl repository;

  setUp(() {
    remoteDataSource = _MockSubjectsRemoteDataSource();
    repository = SubjectsRepositoryImpl(remoteDataSource);
  });

  group('getSubjects', () {
    test('returns subjects on successful response', () async {
      // Arrange
      when(() => remoteDataSource.getSubjects(
        childId: any(named: 'childId'),
        termId: any(named: 'termId'),
        pathId: any(named: 'pathId'),
      )).thenAnswer(
        (_) async => Response(
          data: [
            {
              'id': 1,
              'name': 'Mathematics',
              'description': 'Math subject',
              'image': 'https://example.com/math.jpg',
              'progress': 0.75,
              'difficulty': 'Medium',
              'custom_field': 'custom_value',
            }
          ],
          requestOptions: RequestOptions(path: '/api/public/subjects'),
        ),
      );

      // Act
      final result = await repository.getSubjects(
        childId: 1,
        termId: 1,
        pathId: 1,
      );

      // Assert
      expect(result.isRight, true);
      result.fold(
        (failure) => fail('Expected success but got failure: $failure'),
        (subjects) {
          expect(subjects.length, 1);
          expect(subjects.first.id, 1);
          expect(subjects.first.name, 'Mathematics');
          expect(subjects.first.description, 'Math subject');
          expect(subjects.first.imageUrl, 'https://example.com/math.jpg');
          expect(subjects.first.progress, 0.75);
          expect(subjects.first.difficulty, 'Medium');
          expect(subjects.first.customFields['custom_field'], 'custom_value');
        },
      );
    });

    test('returns NetworkFailure on DioException', () async {
      // Arrange
      when(() => remoteDataSource.getSubjects(
        childId: any(named: 'childId'),
        termId: any(named: 'termId'),
        pathId: any(named: 'pathId'),
      )).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/public/subjects'),
          type: DioExceptionType.connectionError,
        ),
      );

      // Act
      final result = await repository.getSubjects(
        childId: 1,
        termId: 1,
        pathId: 1,
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (subjects) => fail('Expected failure but got success: $subjects'),
      );
    });

    test('returns UnknownFailure on unexpected error', () async {
      // Arrange
      when(() => remoteDataSource.getSubjects(
        childId: any(named: 'childId'),
        termId: any(named: 'termId'),
        pathId: any(named: 'pathId'),
      )).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await repository.getSubjects(
        childId: 1,
        termId: 1,
        pathId: 1,
      );

      // Assert
      expect(result.isLeft, true);
      result.fold(
        (failure) => expect(failure, isA<UnknownFailure>()),
        (subjects) => fail('Expected failure but got success: $subjects'),
      );
    });
  });
}
