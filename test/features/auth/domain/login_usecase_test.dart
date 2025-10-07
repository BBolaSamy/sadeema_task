import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/features/auth/domain/entities/user.dart';
import 'package:sadeema_task/features/auth/domain/repositories/auth_repository.dart';
import 'package:sadeema_task/features/auth/domain/usecases/login_usecase.dart';

class _MockAuthRepo extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepo repo;
  late LoginUseCase usecase;

  setUp(() {
    repo = _MockAuthRepo();
    usecase = LoginUseCase(repo);
  });

  test('returns User on success', () async {
    final user = const User(
      id: 1, 
      name: 'Test', 
      token: 't',
      phone: '01029535630',
      type: 'child',
      systemId: 1,
      stageId: 1,
      classroomId: 1,
      termId: 1,
    );
    when(() => repo.login(
          emailOrPhone: any(named: 'emailOrPhone'),
          password: any(named: 'password'),
          type: any(named: 'type'),
          notiId: any(named: 'notiId'),
          mobileId: any(named: 'mobileId'),
          mobileType: any(named: 'mobileType'),
        )).thenAnswer((_) async => Right(user));

    final result = await usecase(
      emailOrPhone: '010',
      password: '123456',
      type: 'child',
      notiId: 'n',
      mobileId: 'm',
      mobileType: 'apk',
    );
    expect(result.isRight, true);
  });

  test('returns Failure on error', () async {
    when(() => repo.login(
          emailOrPhone: any(named: 'emailOrPhone'),
          password: any(named: 'password'),
          type: any(named: 'type'),
          notiId: any(named: 'notiId'),
          mobileId: any(named: 'mobileId'),
          mobileType: any(named: 'mobileType'),
        )).thenAnswer((_) async => const Left(AuthFailure('Invalid')));

    final result = await usecase(
      emailOrPhone: '010',
      password: 'bad',
      type: 'child',
      notiId: 'n',
      mobileId: 'm',
      mobileType: 'apk',
    );
    expect(result.isLeft, true);
  });
}


