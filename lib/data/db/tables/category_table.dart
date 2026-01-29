import 'package:drift/drift.dart';

class Categories extends Table{
  IntColumn get id => integer().autoIncrement()();
  Column<String> get name=> text().withLength(min: 3,max: 50)();
  Column<String> get color => text().withLength(min: 7,max: 10)();
  Column<DateTime> get createdAt => dateTime().withDefault(currentDateAndTime)();

}