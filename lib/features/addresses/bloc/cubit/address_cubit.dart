import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/domain/usecases/address_usecases.dart';
import 'package:bloc/bloc.dart';

class AddressCubit extends Cubit<AddressState> {
  final GetAddressesUsecase _getAddresses;
  final SelectAddressUsecase _selectAddress;
  final SaveAddressUsecase _saveAddress;
  final DeleteAddressUsecase _deleteAddress;

  AddressCubit({
    required GetAddressesUsecase getAddresses,
    required SelectAddressUsecase selectAddress,
    required SaveAddressUsecase saveAddress,
    required DeleteAddressUsecase deleteAddress,
  }) : _getAddresses = getAddresses,
       _selectAddress = selectAddress,
       _saveAddress = saveAddress,
       _deleteAddress = deleteAddress,
       super(const AddressState.initial());

  Future<void> loadAddresses() async {
    emit(const AddressState.loading());
    final result = await _getAddresses(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(AddressState.error(message: failure.message)),
      (data) => emit(
        AddressState.loaded(addresses: data.$1, selectedAddress: data.$2),
      ),
    );
  }

  Future<void> selectAddress(AddressEntity address) async {
    final result = await _selectAddress(address);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(AddressState.error(message: failure.message)),
      (_) async {
        emit(AddressState.selected(selectedAddress: address));
        await loadAddresses();
      },
    );
  }

  void clearSession() {
    if (!isClosed) emit(const AddressState.initial());
  }

  Future<String?> addAddress(AddressEntity address) async {
    final result = await _saveAddress(address);
    if (isClosed) return null;
    return result.fold(
      (failure) {
        emit(AddressState.error(message: failure.message));
        return failure.message;
      },
      (_) async {
        await loadAddresses();
        return null;
      },
    );
  }

  Future<String?> updateAddress(AddressEntity address) async {
    final result = await _saveAddress(address);
    if (isClosed) return null;
    return result.fold(
      (failure) {
        emit(AddressState.error(message: failure.message));
        return failure.message;
      },
      (_) async {
        await loadAddresses();
        return null;
      },
    );
  }

  Future<void> deleteAddress(String addressID) async {
    final result = await _deleteAddress(addressID);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(AddressState.error(message: failure.message)),
      (_) => loadAddresses(),
    );
  }
}
