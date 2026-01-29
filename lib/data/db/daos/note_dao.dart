import 'package:drift/drift.dart';
import 'package:note_app_drift/data/db/app_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../dto/note_with_category.dart';
import '../tables/note_table.dart';
part 'note_dao.g.dart';

@riverpod
NoteDao noteDao(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return NoteDao(db);
}

@DriftAccessor(tables: [NoteTable])
class NoteDao extends DatabaseAccessor<AppDatabase> with _$NoteDaoMixin {
  NoteDao(super.attachedDatabase);
  Future<List<NoteTableData>> getAllNotes() {
    return select(noteTable).get();
  }

  Future<int> insertNote(NoteTableCompanion note) {
    return into(noteTable).insert(note);
  }

  Future<NoteTableData?> getNoteById(int id) {
    return (select(noteTable)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateNote(NoteTableCompanion note) {
    return update(noteTable).replace(note);
  }

  Future<int> patchNote(NoteTableCompanion note) {
    return (update(
      noteTable,
    )..where((tbl) => tbl.id.equals(note.id.value))).write(note);
  }

  // delete a record by id
  Future<int> deleteNote(int id) {
    return (delete(noteTable)..where((t) => t.id.equals(id))).go();
  }

  // delete all notes
  Future<int> deleteAllNotes() {
    return delete(noteTable).go();
  }

  Stream<List<NoteWithCategory>> watchAllNotes() {
    // return (select(noteTable)..orderBy([
    //       (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
    //     ]))
    //     .watch();
    final query = select(noteTable).join([
      leftOuterJoin(categories, categories.id.equalsExp(noteTable.categoryId)),
    ])..orderBy([OrderingTerm.desc(noteTable.createdAt)]);
    return query.watch().map((rows) {
      return rows.map((row) {
        return NoteWithCategory(
          note: row.readTable(noteTable),
          category: row.readTableOrNull(
            categories,
          ), // Use readTableOrNull to avoid null errors
        );
      }).toList();
    });
  }

  // search notes by title or description
  Stream<List<NoteTableData>> searchNotes(String query) {
    final searchTerm = '%${query.toLowerCase()}%';

    return (select(noteTable)
          ..where(
            (t) => t.title.like(searchTerm) | t.description.like(searchTerm),
          )
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }
}
