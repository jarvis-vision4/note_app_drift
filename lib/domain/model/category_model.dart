import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/db/app_database.dart';
part 'category_model.freezed.dart';

@freezed
abstract class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    @Default(0) int id,
    required String name,
    required String color,
  }) = _CategoryModel;

  factory CategoryModel.fromEntity(Category category) {
    return CategoryModel(
      id: category.id,
      name: category.name,
      color: category.color,
    );

  }

}