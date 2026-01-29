import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:note_app_drift/data/db/app_database.dart';

part 'note_with_category.freezed.dart';

@freezed
abstract class NoteWithCategory with _$NoteWithCategory {
  factory NoteWithCategory({
    final NoteTableData? note,
    final Category? category,
  }) = _NoteWithCategory;
}
