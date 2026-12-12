import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/materi.dart';
import '../providers/materi_provider.dart';
import '../services/pdf_service.dart';

class FormMateriScreen extends StatefulWidget {
  final int mataKuliahId;
  final Materi? materi;

  const FormMateriScreen({super.key, required this.mataKuliahId, this.materi});

  @override
  State<FormMateriScreen> createState() => _FormMateriScreenState();
}

class _FormMateriScreenState extends State<FormMateriScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pdfService = PdfService();
  late final TextEditingController _judulCtrl;
  late final TextEditingController _ringkasanCtrl;

  String? _pathPdf;
  String? _pathBaru;
  String? _errorPdf;
  bool _tersimpan = false;
  bool _menyimpan = false;

  bool get _modeUbah => widget.materi != null;

  @override
  void initState() {
    super.initState();
    _judulCtrl = TextEditingController(text: widget.materi?.judul ?? '');
    _ringkasanCtrl =
        TextEditingController(text: widget.materi?.ringkasan ?? '');
    _pathPdf = widget.materi?.pathPdf;
  }

  @override
  void dispose() {
    if (!_tersimpan && _pathBaru != null) {
      _pdfService.hapusFile(_pathBaru!);
    }
    _judulCtrl.dispose();
    _ringkasanCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihPdf() async {
    final hasil = await _pdfService.pilihDanSalin();
    if (hasil == null || !mounted) return;

    if (_pathBaru != null) {
      await _pdfService.hapusFile(_pathBaru!);
    }
    setState(() {
      _pathBaru = hasil.path;
      _pathPdf = hasil.path;
      _errorPdf = null;
      if (_judulCtrl.text.trim().isEmpty) {
        _judulCtrl.text = hasil.judulSaran;
      }
    });
  }

  Future<void> _simpan() async {
    setState(() {
      _errorPdf = _pathPdf == null ? 'Pilih file PDF dulu' : null;
    });
    final valid = _formKey.currentState!.validate();
    if (!valid || _pathPdf == null) return;

    setState(() => _menyimpan = true);
    final provider = context.read<MateriProvider>();
    final navigator = Navigator.of(context);
    final ringkasan = _ringkasanCtrl.text.trim();

    if (_modeUbah) {
      final lama = widget.materi!;
      final materi = Materi(
        id: lama.id,
        mataKuliahId: lama.mataKuliahId,
        judul: _judulCtrl.text.trim(),
        pathPdf: _pathPdf!,
        ringkasan: ringkasan.isEmpty ? null : ringkasan,
        halamanTerakhir: _pathBaru != null ? 1 : lama.halamanTerakhir,
        selesai: lama.selesai,
      );
      await provider.ubah(
        materi,
        pathLama: _pathBaru != null ? lama.pathPdf : null,
      );
    } else {
      await provider.tambah(
        Materi(
          mataKuliahId: widget.mataKuliahId,
          judul: _judulCtrl.text.trim(),
          pathPdf: _pathPdf!,
          ringkasan: ringkasan.isEmpty ? null : ringkasan,
        ),
      );
    }

    _tersimpan = true;
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah materi' : 'Tambah materi'),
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
                  labelText: 'Judul materi',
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
              OutlinedButton.icon(
                onPressed: _pilihPdf,
                icon: const Icon(Icons.upload_file),
                label: Text(
                  _pathPdf == null ? 'Pilih PDF dari HP' : 'Ganti file PDF',
                ),
              ),
              const SizedBox(height: 8),
              if (_pathPdf != null)
                Text('File: ${PdfService.namaTampil(_pathPdf!)}'),
              if (_errorPdf != null)
                Text(
                  _errorPdf!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ringkasanCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Ringkasan singkat (opsional)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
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