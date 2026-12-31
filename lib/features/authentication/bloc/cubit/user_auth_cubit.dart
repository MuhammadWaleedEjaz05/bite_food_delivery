import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserAuthCubit extends Cubit<UserAuthState> {
  final AuthRepository _repository;
  final LoginUsecase _login;
  final LogoutUsecase _logout;
  final RegisterUsecase _register;
  final CheckAuthStatusUsecase _checkAuthStatus;
  final ResetPasswordUsecase _resetPassword;
  final ConfirmResetPasswordUsecase _confirmResetPassword;
  final UpdateProfileUsecase _updateProfile;
  final DeleteUserAddressUsecase _deleteAddress;
  final SignInWithGoogleUsecase _signInWithGoogle;

  UserAuthCubit({
    required AuthRepository repository,
    required LoginUsecase login,
    required LogoutUsecase logout,
    required RegisterUsecase register,
    required CheckAuthStatusUsecase checkAuthStatus,
    required ResetPasswordUsecase resetPassword,
    required ConfirmResetPasswordUsecase confirmResetPassword,
    required UpdateProfileUsecase updateProfile,
    required DeleteUserAddressUsecase deleteAddress,
    required SignInWithGoogleUsecase signInWithGoogle,
    bool autoCheck = true,
  }) : _repository = repository,
       _login = login,
       _logout = logout,
       _register = register,
       _checkAuthStatus = checkAuthStatus,
       _resetPassword = resetPassword,
       _confirmResetPassword = confirmResetPassword,
       _updateProfile = updateProfile,
       _deleteAddress = deleteAddress,
       _signInWithGoogle = signInWithGoogle,
       super(const UserAuthState.initial()) {
    if (autoCheck) {
      this.checkAuthStatus();
    }
  }

  Future<void> login(String email, String password) async {
    emit(const UserAuthState.loading());
    final result = await _login(LoginParams(email: email, password: password));
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (user) => emit(UserAuthState.loggedIn(user)),
    );
  }

  Future<void> logout() async {
    emit(const UserAuthState.loading());
    final result = await _logout(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (_) => emit(const UserAuthState.loggedOut()),
    );
  }

  Future<void> register(UserEntity user) async {
    emit(const UserAuthState.loading());
    final result = await _register(user);
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (_) => emit(const UserAuthState.created()),
    );
  }

  Future<void> checkAuthStatus() async {
    final result = await _checkAuthStatus(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (user) => emit(
        user == null
            ? const UserAuthState.loggedOut()
            : UserAuthState.loggedIn(user),
      ),
    );
  }

  Future<void> resetPassword(String email) async {
    emit(const UserAuthState.loading());
    final result = await _resetPassword(email);
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (_) => emit(const UserAuthState.initial()),
    );
  }

  Future<void> confirmResetPassword(String code, String newPassword) async {
    emit(const UserAuthState.loading());
    final result = await _confirmResetPassword(
      ConfirmResetPasswordParams(code, newPassword),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (_) => emit(const UserAuthState.initial()),
    );
  }

  Future<String?> updateUserProfile(Map<String, dynamic> updates) async {
    for (final entry in updates.entries) {
      String? error;
      if (entry.key == 'fullName') {
        error = await updateProfile('Full Name', entry.value);
      } else if (entry.key == 'email') {
        error = await updateProfile('Email', entry.value);
      } else if (entry.key == 'phoneNumber') {
        error = await updateProfile('Phone Number', entry.value);
      } else if (entry.key == 'bio') {
        error = await updateProfile('Bio', entry.value);
      }
      if (error != null) return error;
    }
    return null;
  }

  Future<String?> updateProfile(String title, dynamic value) async {
    final previousUser = state.whenOrNull(loggedIn: (user) => user);
    emit(const UserAuthState.loading());
    final result = await _updateProfile(UpdateProfileParams(title, value));
    if (isClosed) return null;
    return result.fold(
      (failure) {
        emit(
          previousUser != null
              ? UserAuthState.loggedIn(previousUser)
              : UserAuthState.error(failure.message),
        );
        return failure.message;
      },
      (user) {
        emit(UserAuthState.loggedIn(user));
        return null;
      },
    );
  }

  Stream<List<AddressEntity>> watchAddresses() => _repository.watchAddresses();

  Future<String?> deleteAddress(String addressID) async {
    final previousUser = state.whenOrNull(loggedIn: (user) => user);
    emit(const UserAuthState.loading());
    final result = await _deleteAddress(addressID);
    if (isClosed) return null;
    return result.fold(
      (failure) {
        emit(
          previousUser != null
              ? UserAuthState.loggedIn(previousUser)
              : UserAuthState.error(failure.message),
        );
        return failure.message;
      },
      (user) {
        emit(UserAuthState.loggedIn(user));
        return null;
      },
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const UserAuthState.loading());
    final result = await _signInWithGoogle(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(UserAuthState.error(failure.message)),
      (user) => emit(UserAuthState.loggedIn(user)),
    );
  }
}
