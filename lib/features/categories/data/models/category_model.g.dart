// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    _CategoryModel(
      categoryID: _readCategoryId(json, 'id') as String,
      categoryName: _readCategoryName(json, 'name') as String,
      categoryImage: _readCategoryImage(json, 'image') as String,
    );

Map<String, dynamic> _$CategoryModelToJson(_CategoryModel instance) =>
    <String, dynamic>{
      'id': instance.categoryID,
      'name': instance.categoryName,
      'image': instance.categoryImage,
    };
