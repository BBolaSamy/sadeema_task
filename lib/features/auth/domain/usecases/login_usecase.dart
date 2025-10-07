import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/either.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<Either<Failure, User>> call({
    required String emailOrPhone,
    required String password,
    required String type,
    required String notiId,
    required String mobileId,
    required String mobileType,
  }) async {
    return _repository.login(
      emailOrPhone: emailOrPhone,
      password: password,
      type: type,
      notiId: notiId,
      mobileId: mobileId,
      mobileType: mobileType,
    );
  }
}


