import '../models/soal.dart';
import 'database_service.dart';

class SoalService {
  Future<List<Soal>> perMateri(int materiId) async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query(
      'soal',
      where: 'materi_id = ?',
      whereArgs: [materiId],
      orderBy: 'id ASC',
    );
    return rows.map(Soal.fromMap).toList();
  }

  Future<int> tambah(Soal soal) async {
    final db = await DatabaseService.instance.database;
    return db.insert('soal', soal.toMap());
  }

  Future<int> ubah(Soal soal) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'soal',
      soal.toMap(),
      where: 'id = ?',
      whereArgs: [soal.id],
    );
  }

  Future<int> hapus(int id) async {
    final db = await DatabaseService.instance.database;
    return db.delete('soal', where: 'id = ?', whereArgs: [id]);
  }
}