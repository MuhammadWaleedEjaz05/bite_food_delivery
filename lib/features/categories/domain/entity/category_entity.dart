import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String categoryID;
  final String categoryName;
  final String categoryImage;

  const CategoryEntity({
    required this.categoryID,
    required this.categoryName,
    required this.categoryImage,
  });

  CategoryEntity copyWith({
    String? categoryID,
    String? categoryName,
    String? categoryImage,
  }) {
    return CategoryEntity(
      categoryID: categoryID ?? this.categoryID,
      categoryName: categoryName ?? this.categoryName,
      categoryImage: categoryImage ?? this.categoryImage,
    );
  }

  @override
  List<Object?> get props => [categoryID, categoryName, categoryImage];
}
