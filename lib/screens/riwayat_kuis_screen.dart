import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/materi.dart';
import '../providers/hasil_kuis_provider.dart';
import '../utils/format.dart';

class RiwayatKuisScreen extends StatefulWidget {
  final Materi materi;

  const RiwayatKuisScreen({super.key, required this.materi});

  @override
  State<RiwayatKuisScreen> createState() => _RiwayatKuisScreenState();
}

class _RiwayatKuisScreenState extends State<RiwayatKuisScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<HasilKuisProvider>().muat(widget.materi.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HasilKuisProvider>();

    Widget isi;
    if (provider.memuat) {
      isi = const Center(child: CircularProgressIndicator());
    } else if (provider.error != null) {
      isi = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.error!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => provider.muat(widget.materi.id!),
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
    } else if (provider.daftar.isEmpty) {
      isi = const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Belum ada riwayat kuis.\nKerjakan kuis dulu untuk melihat nilai.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      isi = ListView.builder(
        itemCount: provider.daftar.length,
        itemBuilder: (context, index) {
          final h = provider.daftar[index];
          final nilai = (h.skor * 100 / h.jumlahSoal).round();
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.emoji_events),
              title: Text('Skor ${h.skor} dari ${h.jumlahSoal}'),
              subtitle: Text(formatTanggal(h.tanggal)),
              trailing: Text(
                '$nilai',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Riwayat: ${widget.materi.judul}')),
      body: isi,
    );
  }
}