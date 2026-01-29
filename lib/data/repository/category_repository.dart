import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/model/category_model.dart';
import '../db/app_database.dart';
import '../db/daos/category_dao.dart';

part 'category_repository.g.dart';

@riverpod
CategoryRepository categoryRepository(Ref ref) {
  final dao = ref.watch(categoryDaoProvider);

  return CategoryRepository(dao);
}
class CategoryRepository {
  final CategoryDao _categoryDao;

  CategoryRepository(this._categoryDao);

  Future<List<CategoryModel>> getAllCategory() async {
    try {
      final data = await _categoryDao.getAllCategory();
      return data.map((e) => CategoryModel.fromEntity(e)).toList();
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Stream<List<CategoryModel>> watchAllCategory() {
    try {
      return _categoryDao
          .watchAllCategory()
          .map((data) => data.map((e) => CategoryModel.fromEntity(e)).toList())
          .handleError((e, s) {
        throw Exception('Error watching notes: $e\n$s');
      });
    } catch (e, s) {
      return Stream.error(Exception('Error watching notes: $e\n$s'));
    }
  }

  Future<int> insertCategory(String name, String color) async {
    print(name);
    print(color);
    try {
      final note = CategoriesCompanion(
        name: Value(name),
        color: Value(color),
      );
      final data = await _categoryDao.insertCategory(note);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<CategoryModel?> getCategoryById(int id) async {
    try {
      final data = await _categoryDao.getCategoryById(id);
      return CategoryModel.fromEntity(data!);
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<bool> updateCategory({
    required int id,
    String? name,
    String? color,
  }) async {
    try {
      final note = CategoriesCompanion(
        id: Value(id),
        name: Value.absentIfNull(name),
        color: Value.absentIfNull(color),
      );
      final data = await _categoryDao.updateCategory(note);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> patchCategory({
    required int id,
    String? name,
    String? color,
  }) async {
    try {
      final note = CategoriesCompanion(
        id: Value(id),
        name: Value.absentIfNull(name),
        color: Value.absentIfNull(color),
      );
      final data = await _categoryDao.patchCategory(note);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> deleteCategory(int id) async {
    try {
      final data = await _categoryDao.deleteCategory(id);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> deleteAllCategory() async {
    try {
      final data = await _categoryDao.deleteAllCategory();
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Stream<List<CategoryModel>> searchCategory(String query) {
    try {
      return _categoryDao
          .searchCategory(query)
          .map((data) => data.map((e) => CategoryModel.fromEntity(e)).toList())
          .handleError((e, s) {
        throw Exception('Error watching notes: $e\n$s');
      });
    } catch (e, s) {
      return Stream.error(Exception('Error searching notes: $e\n$s'));
    }
  }

}