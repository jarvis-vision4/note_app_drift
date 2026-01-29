import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoteListView extends ConsumerStatefulWidget {
  const NoteListView({super.key});

  @override
  ConsumerState<NoteListView> createState() => _NoteListViewState();
}

class _NoteListViewState extends ConsumerState<NoteListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes List'),
        actions: [
          MenuAnchor(menuChildren: [
            MenuItemButton(
              onPressed: (){
                showDialog(context: context, builder: (context){
                  return AlertDialog(
                    title: Text("Delete All Nodes"),
                    content: const Text('Are you sure you want to delete all notes?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.of(context).pop();

                        },
                        child: const Text('Delete All'),
                      ),
                    ],
                  );
                });
              },

            )
          ],
          builder: (context,controller,child){
            return IconButton(onPressed: (){
              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            }, icon:Icon(Icons.more_vert));
          },)
        ],
      ),
      body: Center(
        child: Text("Note List View"),
      ),
    );
  }
}
