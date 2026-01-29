import 'package:note_app_drift/domain/model/category_model.dart';

class CategoryStateModel {
  final bool? isLoading;
  final bool? isUpdated;
  final bool? isDeleted;
  final bool? isCreated;
  final List<CategoryModel> categories;
  final CategoryModel? selectedCategory;
  final String selectedColor;
  final int? selectedCategoryId;
  final String? error;
  CategoryStateModel({
    this.isLoading = false,
    this.isUpdated = false,
    this.isDeleted = false,
    this.isCreated = false,
    this.categories = const [],
    this.selectedCategory,
    this.selectedColor = "",
    this.selectedCategoryId,
    this.error = "",
  });
  CategoryStateModel copyWith({
    bool? isLoading,
    bool? isUpdated,
    bool? isDeleted,
    bool? isCreated,
    List<CategoryModel>? categories,
    CategoryModel? selectedCategory,
    String? selectedColor,
    int? selectedCategoryId,
    String? error,
  }) {
    return CategoryStateModel(
      isLoading: isLoading ?? this.isLoading,
      isUpdated: isUpdated ?? this.isUpdated,
      isDeleted: isDeleted ?? this.isDeleted,
      isCreated: isCreated ?? this.isCreated,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      error: error ?? this.error,
    );
  }
}
