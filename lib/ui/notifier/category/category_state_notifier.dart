import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/data/repository/category_repository.dart';
import 'package:note_app_drift/ui/notifier/category/category_state_model.dart';

typedef CategoryStateProvider =
    NotifierProvider<CategoryStateNotifier, CategoryStateModel>;

class CategoryStateNotifier extends Notifier<CategoryStateModel> {
  StreamSubscription? _categoryStreamSubscription;
  @override
  CategoryStateModel build() {
    // TODO: implement build
    ref.onDispose(() {
      _categoryStreamSubscription?.cancel();
    });
    // watch categories when the view model is initialized

    return CategoryStateModel();
  }

  Future<void> watchAllCategory() async {
    _categoryStreamSubscription = ref
        .read(categoryRepositoryProvider)
        .watchAllCategory()
        .listen(
          (data) {
            state = state.copyWith(categories: data);
          },
          onError: (e, s) {
            state = state.copyWith(error: 'Failed to load the notes :$e\n$s');
          },
        );
  }

  Future<void> insertCategory(String name) async {
    state = state.copyWith(isLoading: true, error: null, isCreated: false);

    try {
      final color = state.selectedColor;
      print(color);
      print(name);
      await ref.read(categoryRepositoryProvider).insertCategory(name, color);
      state = state.copyWith(isLoading: false, isCreated: true);
    } catch (e, s) {
      state = state.copyWith(
        isLoading: false,
        error: ' Failed to load the notes :$e\n$s',
      );
    }
  }

  Future<void> deleteCategory(int id) async {
    state = state.copyWith(isLoading: true, error: null, isDeleted: false);

    try {
      await ref.read(categoryRepositoryProvider).deleteCategory(id);
      state = state.copyWith(isLoading: false, isDeleted: true);
    } catch (e, s) {
      state = state.copyWith(
        isLoading: false,
        isDeleted: false,
        error: ' Failed to load the notes :$e\n$s',
      );
    }
  }

  void setSelectedColor(String value) {
    state = state.copyWith(selectedColor: value);
  }

  void setSelectedCategoryId(int id) {
    state = state.copyWith(selectedCategoryId: id);
  }
}
