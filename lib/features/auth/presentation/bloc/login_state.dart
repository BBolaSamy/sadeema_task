part of 'login_bloc.dart';

enum LoginStatus { initial, validating, success, failure }

class LoginState extends Equatable {
  final String phone;
  final String password;
  final LoginStatus status;
  final String? errorMessage;
  final User? user;

  const LoginState({
    required this.phone,
    required this.password,
    required this.status,
    this.errorMessage,
    this.user,
  });

  const LoginState.initial()
      : phone = '',
        password = '',
        status = LoginStatus.initial,
        errorMessage = null,
        user = null;

  LoginState copyWith({
    String? phone,
    String? password,
    LoginStatus? status,
    String? errorMessage,
    User? user,
  }) {
    return LoginState(
      phone: phone ?? this.phone,
      password: password ?? this.password,
      status: status ?? this.status,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [phone, password, status, errorMessage, user];
}


