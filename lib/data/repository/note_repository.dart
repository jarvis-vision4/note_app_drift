import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/model/note_model.dart';
import '../db/app_database.dart';
import '../db/daos/note_dao.dart';

part 'note_repository.g.dart';

@riverpod
NoteRepository noteRepository(Ref ref) {
  final noteDao = ref.watch(noteDaoProvider);

  return NoteRepository(noteDao);
}

class NoteRepository {
  final NoteDao noteDao;

  NoteRepository(this.noteDao);

  Stream<List<NoteModel>> watchAllNotes() {
    try {
      return noteDao
          .watchAllNotes()
          .map((data) => data.map((e) => NoteModel.fromEntity(e)).toList())
          .handleError((e, s) {
            throw Exception('Error watching notes: $e\n$s');
          });
    } catch (e, s) {
      return Stream.error(Exception('Error watching notes: $e\n$s'));
    }
  }

  Future<List<NoteModel>> getAllNotes() async {
    // try {
    //   final data = await noteDao.getAllNotes();
    //   return data.map((e) => NoteModel.fromEntity(e)).toList();
    // } catch (e, s) {
    //   throw Exception('Error fetching notes: $e\n$s');
    // }
    throw UnimplementedError('getAllNotes method is not implemented yet');
  }

  Future<bool> updateNote({
    required int id,
    String? title,
    String? des,
    bool? isCompleted,
  }) async {
    try {
      final note = NoteTableCompanion(
        id: Value(id),
        title: Value.absentIfNull(title),
        description: Value.absentIfNull(des),
        isCompleted: Value.absentIfNull(isCompleted ?? false),
      );
      final data = await noteDao.updateNote(note);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> patchNote({
    required int id,
    String? title,
    String? des,
    bool? isCompleted,
  }) async {
    try {
      final note = NoteTableCompanion(
        id: Value(id),
        title: Value.absentIfNull(title),
        description: Value.absentIfNull(des),
        isCompleted: Value.absentIfNull(isCompleted),
      );
      final data = await noteDao.patchNote(note);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> deleteNote(int id) async {
    try {
      final data = await noteDao.deleteNote(id);
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }

  Future<int> deleteAllNotes() async {
    try {
      final data = await noteDao.deleteAllNotes();
      return data;
    } catch (e, s) {
      throw Exception('Error fetching notes: $e\n$s');
    }
  }
}
