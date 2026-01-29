import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app_drift/ui/views/category_list_view.dart';

import 'data/db/app_database.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context,ref) {
    final db = ref.read(appDatabaseProvider);

    try {
      db.customSelect('SELECT 1').get();
      print('DB connection works ✅');
    } catch (e) {
      print('DB connection failed ❌ $e');
    }

    return CategoryListView();
  }
}
