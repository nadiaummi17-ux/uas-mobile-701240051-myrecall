import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/hasil_kuis_provider.dart';
import 'providers/jadwal_provider.dart';
import 'providers/mata_kuliah_provider.dart';
import 'providers/materi_provider.dart';
import 'providers/soal_provider.dart';
import 'services/database_service.dart';
import 'services/notifikasi_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.instance.database;
  await NotifikasiService.instance.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MataKuliahProvider()..muat()),
        ChangeNotifierProvider(create: (_) => MateriProvider()),
        ChangeNotifierProvider(create: (_) => SoalProvider()),
        ChangeNotifierProvider(create: (_) => HasilKuisProvider()),
        ChangeNotifierProvider(create: (_) => JadwalProvider()),
      ],
      child: const MyRecallApp(),
    ),
  );
}