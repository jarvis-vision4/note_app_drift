import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/data/repository/note_repository.dart';
import 'package:note_app_drift/ui/notifier/note/note_state_model.dart';

class NoteStateNotifier extends Notifier<NoteStateModel> {
  StreamSubscription? _noteStreamSubscription;
  @override
  NoteStateModel build() {
    // TODO: implement build
    ref.onDispose(() {
      _noteStreamSubscription?.cancel();
    });
    return NoteStateModel();
  }

  Future<void> watchAllNotes() async {
    _noteStreamSubscription = ref
        .read(noteRepositoryProvider)
        .watchAllNotes()
        .listen(
          (data) {
            state = state.copyWith(notes: data);
          },
          onError: (e, s) {
            state = state.copyWith(error: 'Failed to load the notes :$e\n$s');
          },
        );
  }
}
