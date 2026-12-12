import '../models/materi.dart';
import 'database_service.dart';

class MateriService {
  Future<List<Materi>> perMataKuliah(int mataKuliahId) async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query(
      'materi',
      where: 'mata_kuliah_id = ?',
      whereArgs: [mataKuliahId],
      orderBy: 'id ASC',
    );
    return rows.map(Materi.fromMap).toList();
  }

  Future<int> tambah(Materi materi) async {
    final db = await DatabaseService.instance.database;
    return db.insert('materi', materi.toMap());
  }

  Future<int> ubah(Materi materi) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'materi',
      materi.toMap(),
      where: 'id = ?',
      whereArgs: [materi.id],
    );
  }

  Future<int> hapus(int id) async {
    final db = await DatabaseService.instance.database;
    return db.delete('materi', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> simpanHalaman(int id, int halaman) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'materi',
      {'halaman_terakhir': halaman},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> setSelesai(int id, bool selesai) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'materi',
      {'selesai': selesai ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}