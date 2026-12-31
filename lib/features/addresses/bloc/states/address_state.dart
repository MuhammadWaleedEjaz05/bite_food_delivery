import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_state.freezed.dart';

@freezed
abstract class AddressState with _$AddressState {
  const factory AddressState.initial() = _AddressInitial;
  const factory AddressState.loading() = _AddressLoading;
  const factory AddressState.loaded({
    required List<AddressEntity> addresses,
    AddressEntity? selectedAddress,
  }) = _AddressesLoaded;
  const factory AddressState.selected({
    required AddressEntity selectedAddress,
  }) = _AddressSelected;
  const factory AddressState.error({required String message}) = _AddressError;
}
