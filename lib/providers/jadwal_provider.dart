import 'package:flutter/foundation.dart';
import '../models/jadwal.dart';
import '../services/jadwal_service.dart';
import '../services/notifikasi_service.dart';

class JadwalProvider extends ChangeNotifier {
  final JadwalService _service = JadwalService();
  final NotifikasiService _notif = NotifikasiService.instance;

  List<Jadwal> _daftar = [];
  bool _memuat = false;
  String? _error;

  List<Jadwal> get daftar => _daftar;
  bool get memuat => _memuat;
  String? get error => _error;

  Jadwal _salin(Jadwal j, {int? id, bool? aktif}) {
    return Jadwal(
      id: id ?? j.id,
      judul: j.judul,
      materiId: j.materiId,
      waktu: j.waktu,
      ulangMingguan: j.ulangMingguan,
      aktif: aktif ?? j.aktif,
    );
  }

  Future<void> muat({bool senyap = false}) async {
    if (!senyap) {
      _memuat = true;
      _error = null;
      notifyListeners();
    }
    try {
      _daftar = await _service.semua();
      _error = null;
    } catch (e) {
      _error = 'Gagal memuat jadwal. Coba lagi.';
    }
    _memuat = false;
    notifyListeners();
  }

  Future<void> tambah(Jadwal jadwal) async {
    final id = await _service.tambah(jadwal);
    await _notif.jadwalkan(_salin(jadwal, id: id));
    await muat(senyap: true);
  }

  Future<void> ubah(Jadwal jadwal) async {
    await _notif.batalkan(jadwal.id!);
    await _service.ubah(jadwal);
    await _notif.jadwalkan(jadwal);
    await muat(senyap: true);
  }

  Future<void> hapus(Jadwal jadwal) async {
    await _notif.batalkan(jadwal.id!);
    await _service.hapus(jadwal.id!);
    await muat(senyap: true);
  }

  Future<void> setAktif(Jadwal jadwal, bool aktif) async {
    await _service.setAktif(jadwal.id!, aktif);
    if (aktif) {
      await _notif.jadwalkan(_salin(jadwal, aktif: true));
    } else {
      await _notif.batalkan(jadwal.id!);
    }
    await muat(senyap: true);
  }
}