import '../models/mata_kuliah.dart';
import 'database_service.dart';

class MataKuliahService {
  Future<List<MataKuliah>> semua() async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query('mata_kuliah', orderBy: 'nama ASC');
    return rows.map(MataKuliah.fromMap).toList();
  }

  Future<int> tambah(MataKuliah mk) async {
    final db = await DatabaseService.instance.database;
    return db.insert('mata_kuliah', mk.toMap());
  }

  Future<int> ubah(MataKuliah mk) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'mata_kuliah',
      mk.toMap(),
      where: 'id = ?',
      whereArgs: [mk.id],
    );
  }

  Future<int> hapus(int id) async {
    final db = await DatabaseService.instance.database;
    return db.delete('mata_kuliah', where: 'id = ?', whereArgs: [id]);
  }
}