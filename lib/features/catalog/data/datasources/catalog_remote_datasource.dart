import 'package:bite_food_delivery/features/food_items/data/models/food_item_model.dart';
import 'package:bite_food_delivery/features/restaurants/data/models/restaurant_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class CatalogRemoteDatasource {
  Future<RestaurantModel?> getRestaurant(String id);
  Future<FoodItemModel?> getFood(String id);
}

class CatalogRemoteDatasourceImpl implements CatalogRemoteDatasource {
  final FirebaseFirestore _database;

  const CatalogRemoteDatasourceImpl(this._database);

  Future<Map<String, dynamic>?> _find(String collection, String id) async {
    if (id.isEmpty || id.contains('/')) return null;
    final reference = _database.collection(collection);
    // Some legacy records have a business ID different from their document ID.
    final matching = await reference.where('id', isEqualTo: id).limit(1).get();
    if (matching.docs.isNotEmpty) {
      return {...matching.docs.first.data(), 'id': id};
    }
    final document = await reference.doc(id).get();
    final raw = document.data();
    if (!document.exists || raw == null) return null;
    return {...raw, 'id': raw['id'] ?? document.id};
  }

  @override
  Future<RestaurantModel?> getRestaurant(String id) async {
    final data = await _find('RestaurantsDB', id);
    return data == null ? null : RestaurantModel.fromJson(data);
  }

  @override
  Future<FoodItemModel?> getFood(String id) async {
    final data = await _find('FoodItemsDB', id);
    return data == null ? null : FoodItemModel.fromJson(data);
  }
}
