import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/addresses/data/datasources/address_datasource.dart';
import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/domain/repository/address_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class AddressRepositoryImpl implements AddressRepository {
  final AddressRemoteDatasource _remote;
  final AddressLocalDatasource _local;

  const AddressRepositoryImpl(this._remote, this._local);

  @override
  Future<Either<Failures, (List<AddressEntity>, AddressEntity?)>>
  loadAddresses() async {
    try {
      final userId = _remote.currentUserId;
      if (userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }
      final models = await _remote.getAddresses(userId);
      final entities = models.map((m) => m.toEntity()).toList();
      final selectedId = await _local.getSelectedAddressId();
      AddressEntity? selected;
      if (selectedId != null) {
        selected =
            entities.where((a) => a.addressID == selectedId).firstOrNull ??
            (entities.isNotEmpty ? entities.first : null);
      } else if (entities.isNotEmpty) {
        selected = entities.first;
      }
      return Right((entities, selected));
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to load addresses'));
    } catch (e) {
      return Left(DatabaseFailure('Failed to load addresses: $e'));
    }
  }

  @override
  Future<Either<Failures, Unit>> selectAddress(AddressEntity address) async {
    try {
      await _local.setSelectedAddressId(address.addressID);
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure('Failed to select address: $e'));
    }
  }

  @override
  Future<Either<Failures, Unit>> saveAddress(AddressEntity address) async {
    try {
      final userId = _remote.currentUserId;
      if (userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }
      final resolved = address.userID.isEmpty
          ? address.copyWith(userID: userId)
          : address;
      await _remote.saveAddress(userId, AddressModel.fromEntity(resolved));
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to save address'));
    } catch (e) {
      return Left(DatabaseFailure('Failed to save address: $e'));
    }
  }

  @override
  Future<Either<Failures, Unit>> deleteAddress(String addressID) async {
    try {
      final userId = _remote.currentUserId;
      if (userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }
      await _remote.deleteAddress(userId, addressID);
      if (await _local.getSelectedAddressId() == addressID) {
        await _local.setSelectedAddressId('');
      }
      return const Right(unit);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to delete address'));
    } catch (e) {
      return Left(DatabaseFailure('Failed to delete address: $e'));
    }
  }
}
