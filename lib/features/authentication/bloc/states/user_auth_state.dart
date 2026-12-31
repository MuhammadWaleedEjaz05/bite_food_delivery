import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_auth_state.freezed.dart';

@freezed
abstract class UserAuthState with _$UserAuthState {
  const factory UserAuthState.initial() = _UserAuthInitial;
  const factory UserAuthState.loggedIn(UserEntity user) = _UserLoggedIn;
  const factory UserAuthState.loggedOut() = _UserLoggedOut;
  const factory UserAuthState.loading() = _UserLoading;
  const factory UserAuthState.created() = _UserCreated;
  const factory UserAuthState.error(String message) = _UserAuthError;
}
