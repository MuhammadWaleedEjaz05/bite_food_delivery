import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_item_model.freezed.dart';
part 'food_item_model.g.dart';

List<String> _stringListFromJson(Object? value) =>
    List<String>.unmodifiable(value as List? ?? const []);

Map<String, String> _stringMapFromJson(Object? value) =>
    Map<String, String>.unmodifiable(
      Map<String, String>.from(value as Map? ?? const {}),
    );

@freezed
abstract class FoodItemModel with _$FoodItemModel {
  const FoodItemModel._();

  const factory FoodItemModel({
    required String id,
    required String name,
    required String category,
    required String description,
    // Legacy Firestore typo preserved verbatim for existing records.
    @JsonKey(name: 'RestuarantId') required String restaurantId,
    required double price,
    @JsonKey(fromJson: _stringListFromJson)
    @Default(<String>[])
    List<String> images,
    @JsonKey(fromJson: _stringListFromJson)
    @Default(<String>[])
    List<String> sizes,
    @JsonKey(fromJson: _stringMapFromJson)
    @Default(<String, String>{})
    Map<String, String> flavors,
    @Default(true) bool? isAvailable,
    @Default(false) bool? isPopular,
    @Default(false) bool? isFavorite,
  }) = _FoodItemModel;

  factory FoodItemModel.fromJson(Map<String, dynamic> json) =>
      _$FoodItemModelFromJson(json);

  factory FoodItemModel.fromEntity(FoodItemEntity entity) => FoodItemModel(
    id: entity.id,
    name: entity.name,
    category: entity.category,
    description: entity.description,
    restaurantId: entity.restaurantId,
    price: entity.price,
    images: List<String>.unmodifiable(entity.images),
    sizes: List<String>.unmodifiable(entity.sizes),
    flavors: Map<String, String>.unmodifiable(entity.flavors),
    isAvailable: entity.isAvailable,
    isPopular: entity.isPopular,
    isFavorite: entity.isFavorite,
  );

  FoodItemEntity toEntity() => FoodItemEntity(
    id: id,
    name: name,
    category: category,
    description: description,
    restaurantId: restaurantId,
    price: price,
    images: List<String>.unmodifiable(images),
    sizes: List<String>.unmodifiable(sizes),
    flavors: Map<String, String>.unmodifiable(flavors),
    isAvailable: isAvailable,
    isPopular: isPopular,
    isFavorite: isFavorite,
  );
}
