import 'package:freezed_annotation/freezed_annotation.dart';

part 'remember_me_state.freezed.dart';

@freezed
abstract class RememberMeState with _$RememberMeState {
  const factory RememberMeState({
    @Default(false) bool isRememberMe,
    String? email,
  }) = _RememberMeState;
}
