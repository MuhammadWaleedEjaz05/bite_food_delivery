import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/domain/repository/address_repository.dart';
import 'package:dartz/dartz.dart';

class GetAddressesUsecase
    extends Usecase<(List<AddressEntity>, AddressEntity?), NoParams> {
  final AddressRepository _repository;
  GetAddressesUsecase(this._repository);

  @override
  Future<Either<Failures, (List<AddressEntity>, AddressEntity?)>> call(
    NoParams params,
  ) => _repository.loadAddresses();
}

class SelectAddressUsecase extends Usecase<Unit, AddressEntity> {
  final AddressRepository _repository;
  SelectAddressUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(AddressEntity address) =>
      _repository.selectAddress(address);
}

class SaveAddressUsecase extends Usecase<Unit, AddressEntity> {
  final AddressRepository _repository;
  SaveAddressUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(AddressEntity address) =>
      _repository.saveAddress(address);
}

class DeleteAddressUsecase extends Usecase<Unit, String> {
  final AddressRepository _repository;
  DeleteAddressUsecase(this._repository);

  @override
  Future<Either<Failures, Unit>> call(String addressID) =>
      _repository.deleteAddress(addressID);
}
