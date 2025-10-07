import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/services/device_info_service.dart';
import '../../../../core/services/fcm_service.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase _loginUseCase;
  final DeviceInfoService _deviceInfoService;
  final FcmService _fcmService;

  LoginBloc(this._loginUseCase, this._deviceInfoService, this._fcmService) : super(const LoginState.initial()) {
    on<PhoneChanged>((event, emit) => emit(state.copyWith(phone: event.phone, errorMessage: null)));
    on<PasswordChanged>((event, emit) => emit(state.copyWith(password: event.password, errorMessage: null)));
    on<LoginSubmitted>(_onSubmit);
    on<LogoutRequested>(_onLogout);
  }

  Future<void> _onSubmit(LoginSubmitted event, Emitter<LoginState> emit) async {
    if (state.phone.isEmpty || state.password.isEmpty) {
      emit(state.copyWith(errorMessage: 'Please enter phone and password'));
      return;
    }
    emit(state.copyWith(status: LoginStatus.validating, errorMessage: null));
    
    try {
      // Get device information and FCM token
      final deviceInfo = await _deviceInfoService.getDeviceInfo();
      final fcmToken = await _fcmService.getFcmToken();
      
      final Either<Failure, User> result = await _loginUseCase(
        emailOrPhone: state.phone,
        password: state.password,
        type: 'child',
        notiId: fcmToken,
        mobileId: deviceInfo.mobileId,
        mobileType: deviceInfo.mobileType,
      );

      result.fold(
        (failure) => emit(state.copyWith(status: LoginStatus.failure, errorMessage: failure.message)),
        (user) => emit(state.copyWith(status: LoginStatus.success, user: user)),
      );
    } catch (e) {
      emit(state.copyWith(
        status: LoginStatus.failure, 
        errorMessage: 'Failed to get device information: ${e.toString()}'
        ));
    }
  }

  void _onLogout(LogoutRequested event, Emitter<LoginState> emit) {
    emit(const LoginState.initial());
  }
}


