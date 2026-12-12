import 'package:flutter/foundation.dart';
import '../models/materi.dart';
import '../services/materi_service.dart';
import '../services/pdf_service.dart';

class MateriProvider extends ChangeNotifier {
  final MateriService _service = MateriService();
  final PdfService _pdf = PdfService();

  List<Materi> _daftar = [];
  bool _memuat = false;
  String? _error;
  int? _mataKuliahId;

  List<Materi> get daftar => _daftar;
  bool get memuat => _memuat;
  String? get error => _error;

  Future<void> muat(int mataKuliahId, {bool senyap = false}) async {
    _mataKuliahId = mataKuliahId;
    if (!senyap) {
      _memuat = true;
      _error = null;
      notifyListeners();
    }
    try {
      _daftar = await _service.perMataKuliah(mataKuliahId);
      _error = null;
    } catch (e) {
      _error = 'Gagal memuat materi. Coba lagi.';
    }
    _memuat = false;
    notifyListeners();
  }

  Future<void> _muatUlang() async {
    if (_mataKuliahId != null) {
      await muat(_mataKuliahId!, senyap: true);
    }
  }

  Future<void> tambah(Materi materi) async {
    await _service.tambah(materi);
    await _muatUlang();
  }

  Future<void> ubah(Materi materi, {String? pathLama}) async {
    await _service.ubah(materi);
    if (pathLama != null) {
      await _pdf.hapusFile(pathLama);
    }
    await _muatUlang();
  }

  Future<void> hapus(Materi materi) async {
    await _service.hapus(materi.id!);
    await _pdf.hapusFile(materi.pathPdf);
    await _muatUlang();
  }

  Future<void> simpanHalaman(int id, int halaman) async {
    await _service.simpanHalaman(id, halaman);
    await _muatUlang();
  }

  Future<void> setSelesai(int id, bool selesai) async {
    await _service.setSelesai(id, selesai);
    await _muatUlang();
  }
}