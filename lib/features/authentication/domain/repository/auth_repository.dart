import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class AuthRepository {
  String? get currentUserId;
  Future<Either<Failures, UserEntity>> login(String email, String password);
  Future<Either<Failures, Unit>> logout();
  Future<Either<Failures, Unit>> register(UserEntity user);
  Future<Either<Failures, UserEntity?>> checkAuthStatus();
  Future<Either<Failures, Unit>> resetPassword(String email);
  Future<Either<Failures, Unit>> confirmResetPassword(
    String code,
    String newPassword,
  );
  Future<Either<Failures, UserEntity>> updateProfile(
    String title,
    dynamic value,
  );
  Stream<List<AddressEntity>> watchAddresses();
  Future<Either<Failures, UserEntity>> deleteAddress(String addressID);
  Future<Either<Failures, UserEntity>> signInWithGoogle();
}
