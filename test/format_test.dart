import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/utils/format.dart';

void main() {
  test('formatTanggal menulis tanggal dan jam dalam bahasa Indonesia', () {
    expect(formatTanggal(DateTime(2026, 12, 5, 9, 7)), '5 Des 2026, 09.07');
  });

  test('namaHari memberi nama hari yang benar', () {
    expect(namaHari(DateTime(2026, 12, 16)), 'Rabu');
  });
}