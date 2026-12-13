import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/materi.dart';
import '../models/soal.dart';
import '../providers/soal_provider.dart';
import 'form_soal_screen.dart';
import 'kuis_screen.dart';
import 'riwayat_kuis_screen.dart';

class DaftarSoalScreen extends StatefulWidget {
  final Materi materi;

  const DaftarSoalScreen({super.key, required this.materi});

  @override
  State<DaftarSoalScreen> createState() => _DaftarSoalScreenState();
}

class _DaftarSoalScreenState extends State<DaftarSoalScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<SoalProvider>().muat(widget.materi.id!);
    });
  }

  Future<void> _konfirmasiHapus(Soal soal) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus soal?'),
        content: const Text('Soal ini akan dihapus dari materi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (ya != true || !mounted) return;

    final provider = context.read<SoalProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await provider.hapus(soal.id!);
    messenger.showSnackBar(const SnackBar(content: Text('Soal dihapus')));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SoalProvider>();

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
            'Belum ada soal.\nKetuk tombol + untuk membuat soal latihan.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      isi = ListView.builder(
        padding: const EdgeInsets.only(bottom: 88),
        itemCount: provider.daftar.length,
        itemBuilder: (context, index) {
          final s = provider.daftar[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(
                s.pertanyaan,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text('Jawaban benar: ${s.jawabanBenar}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FormSoalScreen(
                      materiId: widget.materi.id!,
                      soal: s,
                    ),
                  ),
                );
              },
              trailing: IconButton(
                tooltip: 'Hapus',
                icon: const Icon(Icons.delete),
                onPressed: () => _konfirmasiHapus(s),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Soal: ${widget.materi.judul}'),
        actions: [
          IconButton(
            tooltip: 'Riwayat nilai',
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RiwayatKuisScreen(materi: widget.materi),
                ),
              );
            },
          ),
        ],
      ),
      body: isi,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah soal',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FormSoalScreen(materiId: widget.materi.id!),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: provider.daftar.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => KuisScreen(
                          materi: widget.materi,
                          soal: provider.daftar,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: Text('Mulai kuis (${provider.daftar.length} soal)'),
                ),
              ),
            ),
    );
  }
}