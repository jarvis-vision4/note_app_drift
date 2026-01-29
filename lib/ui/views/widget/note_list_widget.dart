import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoteListWidget extends ConsumerStatefulWidget {
  const NoteListWidget({super.key});

  @override
  ConsumerState<NoteListWidget> createState() => _NoteListWidgetState();
}

class _NoteListWidgetState extends ConsumerState<NoteListWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        // final item = notes[index];
      },
    );
  }
}
