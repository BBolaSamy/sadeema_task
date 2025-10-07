import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sadeema_task/core/error/failure.dart';
import 'package:sadeema_task/core/services/device_info_service.dart';
import 'package:sadeema_task/core/services/fcm_service.dart';
import 'package:sadeema_task/core/utils/either.dart';
import 'package:sadeema_task/features/auth/domain/entities/user.dart';
import 'package:sadeema_task/features/auth/domain/usecases/login_usecase.dart';
import 'package:sadeema_task/features/auth/presentation/bloc/login_bloc.dart';

class _MockLogin extends Mock implements LoginUseCase {}
class _MockDeviceInfoService extends Mock implements DeviceInfoService {}
class _MockFcmService extends Mock implements FcmService {}

void main() {
  late _MockLogin login;
  late _MockDeviceInfoService deviceInfoService;
  late _MockFcmService fcmService;

  setUp(() {
    login = _MockLogin();
    deviceInfoService = _MockDeviceInfoService();
    fcmService = _MockFcmService();
  });

  blocTest<LoginBloc, LoginState>(
    'success flow',
    build: () {
      when(() => deviceInfoService.getDeviceInfo()).thenAnswer(
        (_) async => DeviceInfo(
          mobileId: 'test_device_id',
          mobileType: 'apk',
          appVersion: '1.0.0',
          deviceModel: 'Test Device',
          osVersion: '13',
        ),
      );
      when(() => fcmService.getFcmToken()).thenAnswer((_) async => 'test_fcm_token');
          when(() => login(
                emailOrPhone: any(named: 'emailOrPhone'),
                password: any(named: 'password'),
                type: any(named: 'type'),
                notiId: any(named: 'notiId'),
                mobileId: any(named: 'mobileId'),
                mobileType: any(named: 'mobileType'),
              )).thenAnswer((_) async => const Right(User(
                id: 1, 
                name: 'u', 
                token: 't',
                phone: '01029535630',
                type: 'child',
                systemId: 1,
                stageId: 1,
                classroomId: 1,
                termId: 1,
              )));
      return LoginBloc(login, deviceInfoService, fcmService);
    },
    act: (bloc) {
      bloc.add(const PhoneChanged('010'));
      bloc.add(const PasswordChanged('123456'));
      bloc.add(const LoginSubmitted());
    },
        expect: () => [
          const LoginState(phone: '010', password: '', status: LoginStatus.initial, errorMessage: null, user: null),
          const LoginState(phone: '010', password: '123456', status: LoginStatus.initial, errorMessage: null, user: null),
          const LoginState(phone: '010', password: '123456', status: LoginStatus.validating, errorMessage: null, user: null),
          const LoginState(phone: '010', password: '123456', status: LoginStatus.success, errorMessage: null, user: User(
            id: 1, 
            name: 'u', 
            token: 't',
            phone: '01029535630',
            type: 'child',
            systemId: 1,
            stageId: 1,
            classroomId: 1,
            termId: 1,
          )),
        ],
  );

  blocTest<LoginBloc, LoginState>(
    'failure flow',
    build: () {
      when(() => deviceInfoService.getDeviceInfo()).thenAnswer(
        (_) async => DeviceInfo(
          mobileId: 'test_device_id',
          mobileType: 'apk',
          appVersion: '1.0.0',
          deviceModel: 'Test Device',
          osVersion: '13',
        ),
      );
      when(() => fcmService.getFcmToken()).thenAnswer((_) async => 'test_fcm_token');
      when(() => login(
            emailOrPhone: any(named: 'emailOrPhone'),
            password: any(named: 'password'),
            type: any(named: 'type'),
            notiId: any(named: 'notiId'),
            mobileId: any(named: 'mobileId'),
            mobileType: any(named: 'mobileType'),
          )).thenAnswer((_) async => const Left(AuthFailure('Invalid')));
      return LoginBloc(login, deviceInfoService, fcmService);
    },
    act: (bloc) {
      bloc.add(const PhoneChanged('010'));
      bloc.add(const PasswordChanged('bad'));
      bloc.add(const LoginSubmitted());
    },
    expect: () => [
      const LoginState(phone: '010', password: '', status: LoginStatus.initial, errorMessage: null, user: null),
      const LoginState(phone: '010', password: 'bad', status: LoginStatus.initial, errorMessage: null, user: null),
      const LoginState(phone: '010', password: 'bad', status: LoginStatus.validating, errorMessage: null, user: null),
      const LoginState(phone: '010', password: 'bad', status: LoginStatus.failure, errorMessage: 'Invalid', user: null),
    ],
  );
}


