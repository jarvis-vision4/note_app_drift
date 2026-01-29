import 'package:drift/drift.dart';
import 'package:note_app_drift/data/db/tables/category_table.dart';

class NoteTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  Column<String> get title => text().withLength(min: 1, max: 100)();
  Column<String> get description => text().withLength(min: 1, max: 1000)();
  Column<bool> get isCompleted => boolean().withDefault(Constant(false))();
  Column<DateTime> get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.cascade,
  )();
}
