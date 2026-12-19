import 'package:flutter/material.dart';
import '../models/ringkasan.dart';
import '../services/ringkasan_service.dart';
import '../utils/format.dart';

class RingkasanScreen extends StatefulWidget {
  const RingkasanScreen({super.key});

  @override
  State<RingkasanScreen> createState() => _RingkasanScreenState();
}

class _RingkasanScreenState extends State<RingkasanScreen> {
  final _service = RingkasanService();
  late Future<Ringkasan> _data;

  @override
  void initState() {
    super.initState();
    _data = _service.ambil();
  }

  void _muatUlang() {
    setState(() {
      _data = _service.ambil();
    });
  }

  Widget _kartu(String judul, String nilai) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(judul, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 6),
              Text(nilai, style: Theme.of(context).textTheme.headlineSmall),
            ],
          ),
        ),
      ),
    );
  }

  Widget _grafik(List<NilaiKuis> data) {
    final warna = Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final k in data)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${k.nilai}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 140 * k.nilai / 100,
                      decoration: BoxDecoration(
                        color: warna,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan belajar')),
      body: FutureBuilder<Ringkasan>(
        future: _data,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Gagal memuat ringkasan.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _muatUlang,
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            );
          }

          final r = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async => _muatUlang(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              children: [
                Row(
                  children: [
                    _kartu('Materi selesai',
                        '${r.materiSelesai} / ${r.totalMateri}'),
                    _kartu('Total soal', '${r.totalSoal}'),
                  ],
                ),
                Row(
                  children: [
                    _kartu('Kuis dikerjakan', '${r.jumlahKuis}'),
                    _kartu(
                      'Rata-rata nilai',
                      r.rataRata == null ? '-' : r.rataRata!.round().toString(),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Nilai kuis terakhir',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                if (r.kuisTerakhir.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Belum ada kuis. Grafik muncul setelah kamu mengerjakan kuis.',
                    ),
                  )
                else ...[
                  Text(
                    'Kiri = lebih lama, kanan = lebih baru',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  _grafik(r.kuisTerakhir),
                  const SizedBox(height: 12),
                  for (final k in r.kuisTerakhir.reversed)
                    Card(
                      child: ListTile(
                        title: Text(k.judulMateri),
                        subtitle: Text(formatTanggal(k.tanggal)),
                        trailing: Text(
                          '${k.nilai}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}