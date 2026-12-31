import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

Object? _readCategoryId(Map<dynamic, dynamic> json, String key) =>
    json['id'] ?? json['categoryID'] ?? '';

Object? _readCategoryName(Map<dynamic, dynamic> json, String key) =>
    json['name'] ?? json['categoryName'] ?? '';

Object? _readCategoryImage(Map<dynamic, dynamic> json, String key) =>
    json['image'] ?? json['categoryImage'] ?? '';

@freezed
abstract class CategoryModel with _$CategoryModel {
  const CategoryModel._();

  const factory CategoryModel({
    @JsonKey(name: 'id', readValue: _readCategoryId) required String categoryID,
    @JsonKey(name: 'name', readValue: _readCategoryName)
    required String categoryName,
    @JsonKey(name: 'image', readValue: _readCategoryImage)
    required String categoryImage,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  factory CategoryModel.fromEntity(CategoryEntity entity) => CategoryModel(
    categoryID: entity.categoryID,
    categoryName: entity.categoryName,
    categoryImage: entity.categoryImage,
  );

  CategoryEntity toEntity() => CategoryEntity(
    categoryID: categoryID,
    categoryName: categoryName,
    categoryImage: categoryImage,
  );
}
