import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:bite_food_delivery/features/authentication/data/models/user_model.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remote;

  const AuthRepositoryImpl(this._remote);

  @override
  String? get currentUserId => _remote.currentUserId;

  @override
  Future<Either<Failures, UserEntity>> login(
    String email,
    String password,
  ) async {
    try {
      final model = await _remote.login(email, password);
      return Right(model.toEntity());
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> logout() async {
    try {
      await _remote.logout();
      return const Right(unit);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> register(UserEntity user) async {
    try {
      await _remote.register(UserModel.fromEntity(user));
      return const Right(unit);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, UserEntity?>> checkAuthStatus() async {
    try {
      final model = await _remote.checkAuthStatus();
      return Right(model?.toEntity());
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> resetPassword(String email) async {
    try {
      await _remote.resetPassword(email);
      return const Right(unit);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, Unit>> confirmResetPassword(
    String code,
    String newPassword,
  ) async {
    try {
      await _remote.confirmResetPassword(code, newPassword);
      return const Right(unit);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> updateProfile(
    String title,
    dynamic value,
  ) async {
    try {
      final payload = value is AddressEntity
          ? AddressModel.fromEntity(value)
          : value;
      final model = await _remote.updateProfile(title, payload);
      return Right(model.toEntity());
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Stream<List<AddressEntity>> watchAddresses() => _remote
      .watchAddresses()
      .map((models) => models.map((m) => m.toEntity()).toList());

  @override
  Future<Either<Failures, UserEntity>> deleteAddress(String addressID) async {
    try {
      final model = await _remote.deleteAddress(addressID);
      return Right(model.toEntity());
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signInWithGoogle() async {
    try {
      final model = await _remote.signInWithGoogle();
      return Right(model.toEntity());
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
