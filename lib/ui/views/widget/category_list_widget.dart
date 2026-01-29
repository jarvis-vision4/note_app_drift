import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/ui/notifier/category/category_state_model.dart';

import '../../notifier/category/category_state_notifier.dart';

class CategoryListWidget extends ConsumerStatefulWidget {
  const CategoryListWidget({super.key});

  @override
  ConsumerState<CategoryListWidget> createState() => _CategoryListWidgetState();
}
final categoryStateProvider = CategoryStateProvider(
      () => CategoryStateNotifier(),
);

class _CategoryListWidgetState extends ConsumerState<CategoryListWidget> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      ref.read(categoryStateProvider.notifier).watchAllCategory();
    });
  }
  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(
      categoryStateProvider.select((value) => value.categories),
    );
    CategoryStateModel categoryStateModel=ref.watch(categoryStateProvider);
    print(categoryStateModel.error);
    print(categoryStateModel.isLoading);
    print(categories);
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final item = categories[index];

        return Dismissible(
          key: Key(item.id.toString()),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          direction: DismissDirection.endToStart,
          dismissThresholds: const {DismissDirection.endToStart: 0.7},
          confirmDismiss: (direction) async {
            return await showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text('Delete Category'),
                  content: const Text(
                    'Are you sure you want to delete this category?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(true);
                      },
                      child: const Text('Delete'),
                    ),
                  ],
                );
              },
            );
          },
          onDismissed: (direction) {
            ref.read(categoryStateProvider.notifier).deleteCategory(item.id);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('${item.name} deleted')));
          },
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _parseColor(item.color),
              child: Text(
                item.name[0].toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(item.name),
          ),
        );
      },
    );
  }

  Color _parseColor(String colorString) {
    try {
      return Color(int.parse(colorString.replaceAll('#', '0xFF')));
    } catch (e) {
      return Colors.grey;
    }
  }
}
