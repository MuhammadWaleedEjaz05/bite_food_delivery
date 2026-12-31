import 'package:freezed_annotation/freezed_annotation.dart';

part 'favourite_state.freezed.dart';

enum FavouriteType { restaurant, foodItem }

@freezed
abstract class FavouriteState with _$FavouriteState {
  const factory FavouriteState({
    String? userId,
    @Default(<String>{}) Set<String> keys,
    @Default(<String>{}) Set<String> pending,
    @Default(false) bool loading,
    @Default(false) bool failed,
  }) = _FavouriteState;
}
