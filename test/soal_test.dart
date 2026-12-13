import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/models/soal.dart';

void main() {
  test('Soal toMap lalu fromMap menghasilkan data yang sama', () {
    final asli = Soal(
      id: 1,
      materiId: 2,
      pertanyaan: 'Apa itu SQLite?',
      opsiA: 'Basis data',
      opsiB: 'Bahasa pemrograman',
      opsiC: 'Editor kode',
      opsiD: 'Browser',
      jawabanBenar: 'A',
      pembahasan: 'SQLite adalah basis data ringan.',
    );

    final hasil = Soal.fromMap(asli.toMap());

    expect(hasil.id, 1);
    expect(hasil.materiId, 2);
    expect(hasil.pertanyaan, 'Apa itu SQLite?');
    expect(hasil.jawabanBenar, 'A');
    expect(hasil.pembahasan, 'SQLite adalah basis data ringan.');
  });
}