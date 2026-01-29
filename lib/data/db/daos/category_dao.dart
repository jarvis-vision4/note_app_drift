import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app_database.dart';

import '../tables/category_table.dart';

part 'category_dao.g.dart';

@riverpod
CategoryDao categoryDao(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return CategoryDao(db);
}
@DriftAccessor(tables: [Categories])
class CategoryDao extends DatabaseAccessor<AppDatabase> with _$CategoryDaoMixin{
  CategoryDao(super.attachedDatabase);
// Return all notes from the database
  Future<List<Category>> getAllCategory() {
    return select(categories).get();
  }

  // watch all the notes
  Stream<List<Category>> watchAllCategory() {
    return (select(categories)..orderBy([
          (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
    ]))
        .watch();
  }

  // inser a record into the database
  Future<int> insertCategory(CategoriesCompanion data) {
    return into(categories).insert(data);
  }

  // get a note by id
  Future<Category?> getCategoryById(int id) {
    return (select(categories)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // update a note by id
  Future<bool> updateCategory(CategoriesCompanion data) {
    return update(categories).replace(data);
  }

  // patch the note by id
  Future<int> patchCategory(CategoriesCompanion data) {
    return (update(categories)..where((tbl) => tbl.id.equals(data.id.value)))
        .write(data);
  }

  // delete a record by id
  Future<int> deleteCategory(int id) {
    return (delete(categories)..where((t) => t.id.equals(id))).go();
  }

  // delete all notes
  Future<int> deleteAllCategory() {
    return delete(categories).go();
  }

  // search notes by title or description
  Stream<List<Category>> searchCategory(String query) {
    final searchTerm = '%${query.toLowerCase()}%';

    return (select(categories)
      ..where(
            (t) => t.name.like(searchTerm),
      )
      ..orderBy([
            (t) =>
            OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
      ]))
        .watch();
  }
}