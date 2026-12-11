import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/mata_kuliah_provider.dart';
import 'services/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.instance.database;
  runApp(
    ChangeNotifierProvider(
      create: (_) => MataKuliahProvider()..muat(),
      child: const MyRecallApp(),
    ),
  );
}