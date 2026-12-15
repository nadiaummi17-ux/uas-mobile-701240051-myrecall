import '../models/jadwal.dart';
import 'database_service.dart';

class JadwalService {
  Future<List<Jadwal>> semua() async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query('jadwal', orderBy: 'waktu ASC');
    return rows.map(Jadwal.fromMap).toList();
  }

  Future<int> tambah(Jadwal jadwal) async {
    final db = await DatabaseService.instance.database;
    return db.insert('jadwal', jadwal.toMap());
  }

  Future<int> ubah(Jadwal jadwal) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'jadwal',
      jadwal.toMap(),
      where: 'id = ?',
      whereArgs: [jadwal.id],
    );
  }

  Future<int> hapus(int id) async {
    final db = await DatabaseService.instance.database;
    return db.delete('jadwal', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> setAktif(int id, bool aktif) async {
    final db = await DatabaseService.instance.database;
    return db.update(
      'jadwal',
      {'aktif': aktif ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}