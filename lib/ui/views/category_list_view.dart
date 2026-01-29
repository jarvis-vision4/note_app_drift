import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/ui/notifier/category/category_state_notifier.dart';
import 'package:note_app_drift/ui/views/create_category_view.dart';
import 'package:note_app_drift/ui/views/widget/category_list_widget.dart';

class CategoryListView extends ConsumerStatefulWidget {
  const CategoryListView({super.key});

  @override
  ConsumerState<CategoryListView> createState() => _CategoryListViewState();
}

class _CategoryListViewState extends ConsumerState<CategoryListView> {
  final categoryStateProvider=CategoryStateProvider((){
    return CategoryStateNotifier();
  });
  @override
  Widget build(BuildContext context) {
    _stateListener();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Category List'),
        actions: [
          MenuAnchor(
            menuChildren: [
              MenuItemButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Delete All Category'),
                        content: const Text(
                          'Are you sure you want to delete all category?',
                        ),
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
                    },
                  );
                },
                child: const Text('Clear Category'),
              ),
            ],
            builder: (context, controller, child) {
              return IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {
                  if (controller.isOpen) {
                    controller.close();
                  } else {
                    controller.open();
                  }
                },
              );
            },
          ),
        ],
      ),
      body: CategoryListWidget(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateCategoryView()),
          );
        },
        label: const Text('Add Category'),
        icon: const Icon(Icons.save_outlined),
        heroTag: 'add-category',
      ),
    );
  }
  void _stateListener() {
    ref.listen(categoryStateProvider.select((value) => value.isCreated), (
        rev,
        next,
        ) {
      if (next!=null) {
        //  show a snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Category created successfully!')),
        );
      }
    });
  }
}
