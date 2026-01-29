import 'package:note_app_drift/domain/model/note_model.dart';

class NoteStateModel {
  final bool? isLoading;
  final List<NoteModel>? notes;
  final bool? isNoteCreated;
  final bool? isNoteUpdated;
  final NoteModel? note;
  final String? error;
  NoteStateModel({
    this.notes,
    this.isLoading = false,
    this.isNoteCreated = false,
    this.isNoteUpdated = false,
    this.note,
    this.error = "",
  });
  NoteStateModel copyWith({
    bool? isLoading,
    bool? isNoteCreated,
    bool? isNoteUpdated,
    List<NoteModel>? notes,
    String? error,
  }) {
    return NoteStateModel(
      notes: notes ?? this.notes,
      isLoading: isLoading ?? this.isLoading,
      isNoteCreated: isNoteCreated ?? this.isNoteCreated,
      isNoteUpdated: isNoteUpdated ?? this.isNoteUpdated,
      error: error ?? this.error,
    );
  }
}
