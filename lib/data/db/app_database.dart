import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:note_app_drift/data/db/tables/category_table.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'daos/category_dao.dart';
import 'daos/note_dao.dart';
import 'tables/note_table.dart';
part 'app_database.g.dart';

// This is DB provder
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();

  ref.onDispose(() {
    db.close();
  });

  return db;
}

@DriftDatabase(tables: [NoteTable,Categories],daos: [NoteDao,CategoryDao])
class AppDatabase extends _$AppDatabase{
  AppDatabase():super(_openConnection());

  static QueryExecutor _openConnection(){

    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'note_app.sqlite'));
       return NativeDatabase(file, logStatements: true);
    });

  }
  @override
  // TODO: implement schemaVersion
  int get schemaVersion => 1;
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.createTable(categories);
        }
        if (from < 3) {
          await m.addColumn(noteTable, noteTable.categoryId);
        }
      },
      beforeOpen: (details) async{
        await customStatement('PRAGMA foreign_keys = ON');
      },

    );
  }
}