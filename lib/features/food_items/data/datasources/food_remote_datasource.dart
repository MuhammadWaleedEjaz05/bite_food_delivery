import 'package:bite_food_delivery/features/food_items/data/models/food_item_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class FoodRemoteDatasource {
  Future<List<FoodItemModel>> loadItems({String? restaurantId});
}

class FoodRemoteDatasourceImpl implements FoodRemoteDatasource {
  static const String _collection = 'FoodItemsDB';

  final FirebaseFirestore _database;

  const FoodRemoteDatasourceImpl(this._database);

  @override
  Future<List<FoodItemModel>> loadItems({String? restaurantId}) async {
    Query<Map<String, dynamic>> query = _database.collection(_collection);
    if (restaurantId != null) {
      query = query.where('RestuarantId', isEqualTo: restaurantId);
    }
    final snapshot = await query.get();
    return List.unmodifiable(
      snapshot.docs.map(
        (doc) => FoodItemModel.fromJson({
          ...doc.data(),
          'id': doc.data()['id'] ?? doc.id,
        }),
      ),
    );
  }
}
