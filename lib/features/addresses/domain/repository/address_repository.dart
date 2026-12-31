import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class AddressRepository {
  Future<Either<Failures, (List<AddressEntity>, AddressEntity?)>>
  loadAddresses();
  Future<Either<Failures, Unit>> selectAddress(AddressEntity address);
  Future<Either<Failures, Unit>> saveAddress(AddressEntity address);
  Future<Either<Failures, Unit>> deleteAddress(String addressID);
}
