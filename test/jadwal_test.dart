import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/models/jadwal.dart';
import 'package:my_recall/providers/jadwal_provider.dart';
import 'package:my_recall/screens/form_jadwal_screen.dart';
import 'package:provider/provider.dart';

void main() {
  test('Jadwal toMap lalu fromMap menghasilkan data yang sama', () {
    final asli = Jadwal(
      id: 3,
      judul: 'Ulang materi SQLite',
      waktu: DateTime(2026, 12, 20, 19, 30),
      ulangMingguan: true,
      aktif: false,
    );

    final hasil = Jadwal.fromMap(asli.toMap());

    expect(hasil.id, 3);
    expect(hasil.judul, 'Ulang materi SQLite');
    expect(hasil.waktu, DateTime(2026, 12, 20, 19, 30));
    expect(hasil.ulangMingguan, true);
    expect(hasil.aktif, false);
  });

  testWidgets('form jadwal menolak judul kosong dan waktu belum dipilih',
      (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => JadwalProvider(),
        child: const MaterialApp(home: FormJadwalScreen()),
      ),
    );

    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Pilih tanggal dan jam'), findsOneWidget);
  });
}