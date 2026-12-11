import 'package:flutter/material.dart';
import 'screens/daftar_mata_kuliah_screen.dart';

class MyRecallApp extends StatelessWidget {
  const MyRecallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyRecall',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3F51B5),
      ),
      home: const DaftarMataKuliahScreen(),
    );
  }
}