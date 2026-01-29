import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/db/dto/note_with_category.dart';

part 'note_model.freezed.dart';

@freezed
abstract class NoteModel with _$NoteModel {
  factory NoteModel({
    @Default(0) int id,
    required String title,
    String? description,
    @Default(false) bool isCompleted,
    @Default(1) int categoryId,
    @Default('') String categoryName,
    @Default('') String categoryColor,
    required String createdAt,
  }) = _NoteModel;

  factory NoteModel.fromEntity(NoteWithCategory data) {
    final note = data.note;
    final category = data.category;

    if (note == null) {
      throw Exception('Note data is null');
    }

    return NoteModel(
      id: note.id,
      title: note.title,
      description: note.description,
      isCompleted: note.isCompleted,
      categoryId: note.categoryId ?? 1,
      categoryName: category?.name ?? '',
      categoryColor: category?.color ?? '',
      createdAt: formatDateTimeDifferance(note.createdAt),
    );
  }
}

String formatDateTimeDifferance(DateTime date) {
  final now = DateTime.now();
  final dif = now.difference(date);

  if (dif.inDays > 0) {
    return '${dif.inDays}d ago';
  } else if (dif.inHours > 0) {
    return '${dif.inHours}h ago';
  } else if (dif.inMinutes > 0) {
    return '${dif.inHours}m ago';
  } else {
    return 'just now';
  }
}
