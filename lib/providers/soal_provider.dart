import 'package:flutter/foundation.dart';
import '../models/soal.dart';
import '../services/soal_service.dart';

class SoalProvider extends ChangeNotifier {
  final SoalService _service = SoalService();

  List<Soal> _daftar = [];
  bool _memuat = false;
  String? _error;
  int? _materiId;

  List<Soal> get daftar => _daftar;
  bool get memuat => _memuat;
  String? get error => _error;

  Future<void> muat(int materiId, {bool senyap = false}) async {
    _materiId = materiId;
    if (!senyap) {
      _memuat = true;
      _error = null;
      notifyListeners();
    }
    try {
      _daftar = await _service.perMateri(materiId);
      _error = null;
    } catch (e) {
      _error = 'Gagal memuat soal. Coba lagi.';
    }
    _memuat = false;
    notifyListeners();
  }

  Future<void> _muatUlang() async {
    if (_materiId != null) {
      await muat(_materiId!, senyap: true);
    }
  }

  Future<void> tambah(Soal soal) async {
    await _service.tambah(soal);
    await _muatUlang();
  }

  Future<void> ubah(Soal soal) async {
    await _service.ubah(soal);
    await _muatUlang();
  }

  Future<void> hapus(int id) async {
    await _service.hapus(id);
    await _muatUlang();
  }
}