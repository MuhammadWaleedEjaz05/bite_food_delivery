import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class LoginParams {
  final String email;
  final String password;
  const LoginParams({required this.email, required this.password});
}

class LoginUsecase extends Usecase<UserEntity, LoginParams> {
  final AuthRepository _repository;
  LoginUsecase(this._repository);

  @override
  Future<Either<Failures, UserEntity>> call(LoginParams params) =>
      _repository.login(params.email, params.password);
}

class LogoutUsecase extends Usecase<Unit, NoParams> {
  final AuthRepository _repository;
  LogoutUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(NoParams params) => _repository.logout();
}

class RegisterUsecase extends Usecase<Unit, UserEntity> {
  final AuthRepository _repository;
  RegisterUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(UserEntity user) =>
      _repository.register(user);
}

class CheckAuthStatusUsecase extends Usecase<UserEntity?, NoParams> {
  final AuthRepository _repository;
  CheckAuthStatusUsecase(this._repository);

  @override
  Future<Either<Failures, UserEntity?>> call(NoParams params) =>
      _repository.checkAuthStatus();
}

class ResetPasswordUsecase extends Usecase<Unit, String> {
  final AuthRepository _repository;
  ResetPasswordUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String email) =>
      _repository.resetPassword(email);
}

class ConfirmResetPasswordParams {
  final String code;
  final String newPassword;
  const ConfirmResetPasswordParams(this.code, this.newPassword);
}

class ConfirmResetPasswordUsecase
    extends Usecase<Unit, ConfirmResetPasswordParams> {
  final AuthRepository _repository;
  ConfirmResetPasswordUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(ConfirmResetPasswordParams params) =>
      _repository.confirmResetPassword(params.code, params.newPassword);
}

class UpdateProfileParams {
  final String title;
  final dynamic value;
  const UpdateProfileParams(this.title, this.value);
}

class UpdateProfileUsecase extends Usecase<UserEntity, UpdateProfileParams> {
  final AuthRepository _repository;
  UpdateProfileUsecase(this._repository);

  @override
  Future<Either<Failures, UserEntity>> call(UpdateProfileParams params) =>
      _repository.updateProfile(params.title, params.value);
}

class DeleteUserAddressUsecase extends Usecase<UserEntity, String> {
  final AuthRepository _repository;
  DeleteUserAddressUsecase(this._repository);

  @override
  Future<Either<Failures, UserEntity>> call(String addressID) =>
      _repository.deleteAddress(addressID);
}

class SignInWithGoogleUsecase extends Usecase<UserEntity, NoParams> {
  final AuthRepository _repository;
  SignInWithGoogleUsecase(this._repository);

  @override
  Future<Either<Failures, UserEntity>> call(NoParams params) =>
      _repository.signInWithGoogle();
}
