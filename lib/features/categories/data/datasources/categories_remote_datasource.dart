import 'package:bite_food_delivery/features/categories/data/models/category_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class CategoriesRemoteDatasource {
  Future<List<CategoryModel>> loadCategories();
}

class CategoriesRemoteDatasourceImpl implements CategoriesRemoteDatasource {
  static const String _collection = 'CategoriesDB';

  final FirebaseFirestore _database;

  const CategoriesRemoteDatasourceImpl(this._database);

  @override
  Future<List<CategoryModel>> loadCategories() async {
    final snapshot = await _database.collection(_collection).get();
    return List.unmodifiable(
      snapshot.docs.map(
        (doc) => CategoryModel.fromJson({
          ...doc.data(),
          'id': doc.data()['id'] ?? doc.id,
        }),
      ),
    );
  }
}
