import 'package:flutter/foundation.dart';
import '../models/hasil_kuis.dart';
import '../services/hasil_kuis_service.dart';

class HasilKuisProvider extends ChangeNotifier {
  final HasilKuisService _service = HasilKuisService();

  List<HasilKuis> _daftar = [];
  bool _memuat = false;
  String? _error;

  List<HasilKuis> get daftar => _daftar;
  bool get memuat => _memuat;
  String? get error => _error;

  Future<void> muat(int materiId) async {
    _memuat = true;
    _error = null;
    notifyListeners();
    try {
      _daftar = await _service.perMateri(materiId);
    } catch (e) {
      _error = 'Gagal memuat riwayat. Coba lagi.';
    }
    _memuat = false;
    notifyListeners();
  }

  Future<void> simpan(HasilKuis hasil) async {
    await _service.simpan(hasil);
  }
}