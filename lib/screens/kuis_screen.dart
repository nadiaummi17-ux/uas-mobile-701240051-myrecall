import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/hasil_kuis.dart';
import '../models/materi.dart';
import '../models/soal.dart';
import '../providers/hasil_kuis_provider.dart';
import 'hasil_kuis_screen.dart';

class KuisScreen extends StatefulWidget {
  final Materi materi;
  final List<Soal> soal;

  const KuisScreen({super.key, required this.materi, required this.soal});

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  late final List<Soal> _soal;
  late final List<String?> _jawaban;
  int _index = 0;
  String? _dipilih;
  bool _menyimpan = false;

  @override
  void initState() {
    super.initState();
    _soal = List.of(widget.soal)..shuffle();
    _jawaban = List<String?>.filled(_soal.length, null);
  }

  Future<void> _lanjut() async {
    if (_index < _soal.length - 1) {
      setState(() {
        _index++;
        _dipilih = null;
      });
    } else {
      await _selesai();
    }
  }

  Future<void> _selesai() async {
    setState(() => _menyimpan = true);

    var skor = 0;
    for (var i = 0; i < _soal.length; i++) {
      if (_jawaban[i] == _soal[i].jawabanBenar) skor++;
    }

    final provider = context.read<HasilKuisProvider>();
    final navigator = Navigator.of(context);

    await provider.simpan(
      HasilKuis(
        materiId: widget.materi.id!,
        skor: skor,
        jumlahSoal: _soal.length,
        tanggal: DateTime.now(),
      ),
    );

    navigator.pushReplacement(
      MaterialPageRoute(
        builder: (_) => HasilKuisScreen(
          materi: widget.materi,
          soal: _soal,
          jawaban: _jawaban,
          skor: skor,
        ),
      ),
    );
  }

  Widget _kartuOpsi(String huruf, String teks, String benar) {
    final dijawab = _dipilih != null;
    Color? warna;
    IconData? ikon;
    if (dijawab) {
      if (huruf == benar) {
        warna = Colors.green.shade100;
        ikon = Icons.check_circle;
      } else if (huruf == _dipilih) {
        warna = Colors.red.shade100;
        ikon = Icons.cancel;
      }
    }

    return Card(
      color: warna,
      child: ListTile(
        leading: CircleAvatar(child: Text(huruf)),
        title: Text(teks),
        textColor: warna == null ? null : Colors.black87,
        iconColor: warna == null ? null : Colors.black87,
        trailing: ikon == null ? null : Icon(ikon),
        onTap: dijawab
            ? null
            : () {
                setState(() {
                  _dipilih = huruf;
                  _jawaban[_index] = huruf;
                });
              },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final soal = _soal[_index];
    final opsi = {
      'A': soal.opsiA,
      'B': soal.opsiB,
      'C': soal.opsiC,
      'D': soal.opsiD,
    };
    final dijawab = _dipilih != null;
    final terakhir = _index == _soal.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text('Kuis: ${widget.materi.judul}')),
      body: Column(
        children: [
          LinearProgressIndicator(value: (_index + 1) / _soal.length),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Soal ${_index + 1} dari ${_soal.length}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    soal.pertanyaan,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  for (final e in opsi.entries)
                    _kartuOpsi(e.key, e.value, soal.jawabanBenar),
                  if (dijawab && soal.pembahasan != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text('Pembahasan: ${soal.pembahasan}'),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: dijawab && !_menyimpan ? _lanjut : null,
                  child: Text(terakhir ? 'Selesai' : 'Berikutnya'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}