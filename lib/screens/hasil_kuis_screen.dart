import 'package:flutter/material.dart';
import '../models/materi.dart';
import '../models/soal.dart';
import 'kuis_screen.dart';

class HasilKuisScreen extends StatelessWidget {
  final Materi materi;
  final List<Soal> soal;
  final List<String?> jawaban;
  final int skor;

  const HasilKuisScreen({
    super.key,
    required this.materi,
    required this.soal,
    required this.jawaban,
    required this.skor,
  });

  String get _pesan {
    final persen = skor * 100 / soal.length;
    if (persen >= 80) return 'Bagus sekali!';
    if (persen >= 60) return 'Lumayan, terus berlatih.';
    return 'Ayo ulang materinya lagi.';
  }

  @override
  Widget build(BuildContext context) {
    final persen = (skor * 100 / soal.length).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil kuis')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '$skor / ${soal.length}',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 4),
                  Text('Nilai $persen'),
                  const SizedBox(height: 8),
                  Text(
                    _pesan,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Pembahasan',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < soal.length; i++)
            Card(
              child: ListTile(
                leading: Icon(
                  jawaban[i] == soal[i].jawabanBenar
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: jawaban[i] == soal[i].jawabanBenar
                      ? Colors.green
                      : Colors.red,
                ),
                title: Text(soal[i].pertanyaan),
                subtitle: Text(
                  'Jawabanmu: ${jawaban[i] ?? '-'}  |  '
                  'Jawaban benar: ${soal[i].jawabanBenar}'
                  '${soal[i].pembahasan == null ? '' : '\n${soal[i].pembahasan}'}',
                ),
              ),
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => KuisScreen(materi: materi, soal: soal),
                      ),
                    );
                  },
                  child: const Text('Ulangi kuis'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Selesai'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}