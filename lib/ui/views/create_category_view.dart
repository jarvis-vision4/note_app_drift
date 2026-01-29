import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/ui/notifier/category/category_state_notifier.dart';

import '../notifier/category/category_state_model.dart';

class CreateCategoryView extends ConsumerStatefulWidget {
  const CreateCategoryView({super.key});

  @override
  ConsumerState<CreateCategoryView> createState() => _CreateCategoryViewState();
}

class _CreateCategoryViewState extends ConsumerState<CreateCategoryView> {
  final categoryStateProvider = CategoryStateProvider(
    () => CategoryStateNotifier(),
  );
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  final List<String> _colors = [
    '#2196F3', // Blue
    '#4CAF50', // Green
    '#F44336', // Red
    '#FF9800', // Orange
    '#9C27B0', // Purple
    '#00BCD4', // Cyan
  ];
  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }


  @override
  Widget build(BuildContext context) {
    CategoryStateModel categoryStateModel=ref.watch(categoryStateProvider);
    print(categoryStateModel.error);
    print(categoryStateModel.isLoading);
    return Scaffold(
      appBar: AppBar(title: const Text('Create Category')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter category name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                Consumer(
                  builder: (context, ref, child) {
                    final selectedColor = ref.watch(
                      categoryStateProvider.select(
                        (value) => value.selectedColor,
                      ),
                    );
                    return SizedBox(
                      height: 60,
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          final colorString = _colors[index];

                          return GestureDetector(
                            onTap: () {
                              ref
                                  .read(categoryStateProvider.notifier)
                                  .setSelectedColor(colorString);
                            },
                            child: CircleAvatar(
                              backgroundColor: _parseColor(colorString),
                              radius: 24,
                              child: selectedColor == colorString
                                  ? const Icon(Icons.check, color: Colors.white)
                                  : null,
                            ),
                          );
                        },
                        itemCount: _colors.length,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: ()async{
          final name = _nameController.text;
          await ref.read(categoryStateProvider.notifier).insertCategory(name);
        },
        label: const Text('Save'),
        icon: const Icon(Icons.save),
      ),
    );
  }

  void _saveCategory() async{
    final isValid = _formKey.currentState?.validate() ?? false;
    if (isValid) {


    }

  }

  Color _parseColor(String colorString) {
    try {
      return Color(int.parse(colorString.replaceAll('#', '0xFF')));
    } catch (e) {
      return Colors.grey;
    }
  }
}
