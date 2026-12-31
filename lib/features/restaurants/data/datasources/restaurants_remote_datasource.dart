import 'package:bite_food_delivery/features/restaurants/data/models/restaurant_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class RestaurantsRemoteDatasource {
  Future<List<RestaurantModel>> loadRestaurants();
}

class RestaurantsRemoteDatasourceImpl implements RestaurantsRemoteDatasource {
  static const String _collection = 'RestaurantsDB';

  final FirebaseFirestore _database;

  const RestaurantsRemoteDatasourceImpl(this._database);

  @override
  Future<List<RestaurantModel>> loadRestaurants() async {
    final snapshot = await _database.collection(_collection).get();
    return List.unmodifiable(
      snapshot.docs.map(
        (doc) => RestaurantModel.fromJson({
          ...doc.data(),
          'id': doc.data()['id'] ?? doc.id,
        }),
      ),
    );
  }
}
