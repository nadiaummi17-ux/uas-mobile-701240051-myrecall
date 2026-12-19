import 'package:flutter/material.dart';
import '../models/hasil_cari.dart';
import '../services/materi_service.dart';
import 'baca_pdf_screen.dart';

class CariMateriScreen extends StatefulWidget {
  const CariMateriScreen({super.key});

  @override
  State<CariMateriScreen> createState() => _CariMateriScreenState();
}

class _CariMateriScreenState extends State<CariMateriScreen> {
  final _service = MateriService();
  final _ctrl = TextEditingController();
  List<HasilCari> _hasil = [];
  bool _memuat = false;
  String? _error;
  int _nomorCari = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _cari(String kata) async {
    final q = kata.trim();
    final nomor = ++_nomorCari;

    if (q.isEmpty) {
      setState(() {
        _hasil = [];
        _memuat = false;
        _error = null;
      });
      return;
    }

    setState(() {
      _memuat = true;
      _error = null;
    });
    try {
      final data = await _service.cari(q);
      if (!mounted || nomor != _nomorCari) return;
      setState(() {
        _hasil = data;
        _memuat = false;
      });
    } catch (e) {
      if (!mounted || nomor != _nomorCari) return;
      setState(() {
        _error = 'Pencarian gagal. Coba lagi.';
        _memuat = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final kosongInput = _ctrl.text.trim().isEmpty;

    Widget isi;
    if (_memuat) {
      isi = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      isi = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => _cari(_ctrl.text),
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
    } else if (kosongInput) {
      isi = const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Ketik judul materi untuk mencari\ndi semua mata kuliah.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (_hasil.isEmpty) {
      isi = const Center(child: Text('Tidak ada materi yang cocok.'));
    } else {
      isi = ListView.builder(
        itemCount: _hasil.length,
        itemBuilder: (context, index) {
          final h = _hasil[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: Icon(
                h.materi.selesai ? Icons.check_circle : Icons.picture_as_pdf,
              ),
              title: Text(h.materi.judul),
              subtitle: Text(h.namaMataKuliah),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BacaPdfScreen(materi: h.materi),
                  ),
                );
              },
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _ctrl,
          autofocus: true,
          onChanged: _cari,
          decoration: const InputDecoration(
            hintText: 'Cari judul materi',
            border: InputBorder.none,
          ),
        ),
        actions: [
          if (!kosongInput)
            IconButton(
              tooltip: 'Hapus teks',
              icon: const Icon(Icons.clear),
              onPressed: () {
                _ctrl.clear();
                _cari('');
              },
            ),
        ],
      ),
      body: isi,
    );
  }
}