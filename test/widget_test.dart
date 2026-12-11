import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/providers/mata_kuliah_provider.dart';
import 'package:my_recall/screens/form_mata_kuliah_screen.dart';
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
}