import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/providers/mata_kuliah_provider.dart';
import 'package:my_recall/providers/materi_provider.dart';
import 'package:my_recall/providers/soal_provider.dart';
import 'package:my_recall/screens/form_mata_kuliah_screen.dart';
import 'package:my_recall/screens/form_materi_screen.dart';
import 'package:my_recall/screens/form_soal_screen.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('form menolak nama mata kuliah yang kosong', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => MataKuliahProvider(),
        child: const MaterialApp(home: FormMataKuliahScreen()),
      ),
    );

    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Nama wajib diisi'), findsOneWidget);
  });

  testWidgets('form materi menolak judul kosong dan PDF belum dipilih',
      (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => MateriProvider(),
        child: const MaterialApp(home: FormMateriScreen(mataKuliahId: 1)),
      ),
    );

    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Pilih file PDF dulu'), findsOneWidget);
  });

  testWidgets('form soal menolak pertanyaan kosong', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SoalProvider(),
        child: const MaterialApp(home: FormSoalScreen(materiId: 1)),
      ),
    );

    await tester.ensureVisible(find.text('Simpan'));
    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Pertanyaan wajib diisi'), findsOneWidget);
  });
}