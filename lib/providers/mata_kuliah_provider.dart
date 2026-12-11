import 'package:flutter/foundation.dart';
import '../models/mata_kuliah.dart';
import '../services/mata_kuliah_service.dart';

class MataKuliahProvider extends ChangeNotifier {
  final MataKuliahService _service = MataKuliahService();

  List<MataKuliah> _daftar = [];
  bool _memuat = false;
  String? _error;

  List<MataKuliah> get daftar => _daftar;
  bool get memuat => _memuat;
  String? get error => _error;

  Future<void> muat() async {
    _memuat = true;
    _error = null;
    notifyListeners();
    try {
      _daftar = await _service.semua();
    } catch (e) {
      _error = 'Gagal memuat data. Coba lagi.';
    }
    _memuat = false;
    notifyListeners();
  }

  Future<void> tambah(MataKuliah mk) async {
    await _service.tambah(mk);
    await muat();
  }

  Future<void> ubah(MataKuliah mk) async {
    await _service.ubah(mk);
    await muat();
  }

  Future<void> hapus(int id) async {
    await _service.hapus(id);
    await muat();
  }
}