import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jadwal.dart';
import '../providers/jadwal_provider.dart';

class FormJadwalScreen extends StatefulWidget {
  final Jadwal? jadwal;

  const FormJadwalScreen({super.key, this.jadwal});

  @override
  State<FormJadwalScreen> createState() => _FormJadwalScreenState();
}

class _FormJadwalScreenState extends State<FormJadwalScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulCtrl;
  DateTime? _tanggal;
  TimeOfDay? _jam;
  bool _mingguan = false;
  String? _errorWaktu;
  bool _menyimpan = false;

  bool get _modeUbah => widget.jadwal != null;

  @override
  void initState() {
    super.initState();
    final j = widget.jadwal;
    _judulCtrl = TextEditingController(text: j?.judul ?? '');
    if (j != null) {
      _tanggal = DateTime(j.waktu.year, j.waktu.month, j.waktu.day);
      _jam = TimeOfDay(hour: j.waktu.hour, minute: j.waktu.minute);
      _mingguan = j.ulangMingguan;
    }
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (hasil != null && mounted) {
      setState(() {
        _tanggal = hasil;
        _errorWaktu = null;
      });
    }
  }

  Future<void> _pilihJam() async {
    final hasil = await showTimePicker(
      context: context,
      initialTime: _jam ?? TimeOfDay.now(),
    );
    if (hasil != null && mounted) {
      setState(() {
        _jam = hasil;
        _errorWaktu = null;
      });
    }
  }

  Future<void> _simpan() async {
    final valid = _formKey.currentState!.validate();

    String? error;
    DateTime? waktu;
    if (_tanggal == null || _jam == null) {
      error = 'Pilih tanggal dan jam';
    } else {
      waktu = DateTime(
        _tanggal!.year,
        _tanggal!.month,
        _tanggal!.day,
        _jam!.hour,
        _jam!.minute,
      );
      if (!_mingguan && !waktu.isAfter(DateTime.now())) {
        error = 'Waktu harus di masa depan';
      }
    }
    setState(() => _errorWaktu = error);
    if (!valid || error != null || waktu == null) return;

    setState(() => _menyimpan = true);
    final provider = context.read<JadwalProvider>();
    final navigator = Navigator.of(context);

    final jadwal = Jadwal(
      id: widget.jadwal?.id,
      judul: _judulCtrl.text.trim(),
      materiId: widget.jadwal?.materiId,
      waktu: waktu,
      ulangMingguan: _mingguan,
      aktif: widget.jadwal?.aktif ?? true,
    );

    if (_modeUbah) {
      await provider.ubah(jadwal);
    } else {
      await provider.tambah(jadwal);
    }
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final tanggalTeks = _tanggal == null
        ? 'Pilih tanggal'
        : '${_tanggal!.day}/${_tanggal!.month}/${_tanggal!.year}';
    final jamTeks = _jam == null ? 'Pilih jam' : _jam!.format(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah jadwal' : 'Tambah jadwal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _judulCtrl,
                decoration: const InputDecoration(
                  labelText: 'Judul pengingat',
                  hintText: 'Contoh: Ulang materi SQLite',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final teks = value?.trim() ?? '';
                  if (teks.isEmpty) return 'Judul wajib diisi';
                  if (teks.length < 3) return 'Judul minimal 3 huruf';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pilihTanggal,
                      icon: const Icon(Icons.calendar_today),
                      label: Text(tanggalTeks),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pilihJam,
                      icon: const Icon(Icons.access_time),
                      label: Text(jamTeks),
                    ),
                  ),
                ],
              ),
              if (_errorWaktu != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _errorWaktu!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Ulangi setiap minggu'),
                subtitle: const Text('Pada hari dan jam yang sama'),
                value: _mingguan,
                onChanged: (v) => setState(() {
                  _mingguan = v;
                  _errorWaktu = null;
                }),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _menyimpan ? null : _simpan,
                  child: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}