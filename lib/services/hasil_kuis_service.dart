import '../models/hasil_kuis.dart';
import 'database_service.dart';

class HasilKuisService {
  Future<int> simpan(HasilKuis hasil) async {
    final db = await DatabaseService.instance.database;
    return db.insert('hasil_kuis', hasil.toMap());
  }

  Future<List<HasilKuis>> perMateri(int materiId) async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query(
      'hasil_kuis',
      where: 'materi_id = ?',
      whereArgs: [materiId],
      orderBy: 'tanggal DESC',
    );
    return rows.map(HasilKuis.fromMap).toList();
  }
}