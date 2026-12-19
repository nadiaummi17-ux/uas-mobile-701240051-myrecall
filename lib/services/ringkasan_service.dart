import 'package:sqflite/sqflite.dart';
import '../models/ringkasan.dart';
import 'database_service.dart';

class RingkasanService {
  Future<Ringkasan> ambil() async {
    final db = await DatabaseService.instance.database;

    Future<int> hitung(String sql) async {
      return Sqflite.firstIntValue(await db.rawQuery(sql)) ?? 0;
    }

    final totalMateri = await hitung('SELECT COUNT(*) FROM materi');
    final selesai =
        await hitung('SELECT COUNT(*) FROM materi WHERE selesai = 1');
    final totalSoal = await hitung('SELECT COUNT(*) FROM soal');
    final jumlahKuis = await hitung('SELECT COUNT(*) FROM hasil_kuis');

    final rata = await db.rawQuery(
      'SELECT AVG(skor * 100.0 / jumlah_soal) AS rata FROM hasil_kuis',
    );
    final rataRata = (rata.first['rata'] as num?)?.toDouble();

    final rows = await db.rawQuery('''
      SELECT hasil_kuis.skor, hasil_kuis.jumlah_soal,
             hasil_kuis.tanggal, materi.judul
      FROM hasil_kuis
      JOIN materi ON materi.id = hasil_kuis.materi_id
      ORDER BY hasil_kuis.tanggal DESC
      LIMIT 10
    ''');

    final terakhir = rows
        .map(
          (r) => NilaiKuis(
            judulMateri: r['judul'] as String,
            nilai: ((r['skor'] as int) * 100 / (r['jumlah_soal'] as int))
                .round(),
            tanggal: DateTime.parse(r['tanggal'] as String),
          ),
        )
        .toList()
        .reversed
        .toList();

    return Ringkasan(
      totalMateri: totalMateri,
      materiSelesai: selesai,
      totalSoal: totalSoal,
      jumlahKuis: jumlahKuis,
      rataRata: rataRata,
      kuisTerakhir: terakhir,
    );
  }
}