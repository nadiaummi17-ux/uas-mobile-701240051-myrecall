import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._internal();
  static final DatabaseService instance = DatabaseService._internal();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'myrecall.db');

    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mata_kuliah (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        dosen TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE materi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mata_kuliah_id INTEGER NOT NULL,
        judul TEXT NOT NULL,
        path_pdf TEXT NOT NULL,
        ringkasan TEXT,
        halaman_terakhir INTEGER NOT NULL DEFAULT 1,
        selesai INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (mata_kuliah_id) REFERENCES mata_kuliah (id)
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE soal (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        materi_id INTEGER NOT NULL,
        pertanyaan TEXT NOT NULL,
        opsi_a TEXT NOT NULL,
        opsi_b TEXT NOT NULL,
        opsi_c TEXT NOT NULL,
        opsi_d TEXT NOT NULL,
        jawaban_benar TEXT NOT NULL,
        pembahasan TEXT,
        FOREIGN KEY (materi_id) REFERENCES materi (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE hasil_kuis (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        materi_id INTEGER NOT NULL,
        skor INTEGER NOT NULL,
        jumlah_soal INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (materi_id) REFERENCES materi (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE jadwal (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        judul TEXT NOT NULL,
        materi_id INTEGER,
        waktu TEXT NOT NULL,
        ulang_mingguan INTEGER NOT NULL DEFAULT 0,
        aktif INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (materi_id) REFERENCES materi (id) ON DELETE SET NULL
      )
    ''');
  }
}