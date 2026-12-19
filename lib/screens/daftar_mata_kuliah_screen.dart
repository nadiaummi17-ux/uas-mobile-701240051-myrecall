import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mata_kuliah.dart';
import '../providers/mata_kuliah_provider.dart';
import 'form_mata_kuliah_screen.dart';
import 'daftar_materi_screen.dart';
import 'daftar_jadwal_screen.dart';
import 'cari_materi_screen.dart';
import 'ringkasan_screen.dart';

class DaftarMataKuliahScreen extends StatelessWidget {
  const DaftarMataKuliahScreen({super.key});

  Future<void> _konfirmasiHapus(BuildContext context, MataKuliah mk) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus mata kuliah?'),
        content: Text(
          '"${mk.nama}" beserta semua materinya akan ikut terhapus.',
        ),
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

    if (ya != true || !context.mounted) return;

    final provider = context.read<MataKuliahProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await provider.hapus(mk.id!);
    messenger.showSnackBar(
      const SnackBar(content: Text('Mata kuliah dihapus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MataKuliahProvider>();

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
              onPressed: provider.muat,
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
            'Belum ada mata kuliah.\nKetuk tombol + untuk menambah.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      isi = ListView.builder(
        itemCount: provider.daftar.length,
        itemBuilder: (context, index) {
          final mk = provider.daftar[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(mk.nama),
              subtitle: mk.dosen == null ? null : Text(mk.dosen!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DaftarMateriScreen(mataKuliah: mk),
                  ),
                );
              },
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Ubah',
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FormMataKuliahScreen(mataKuliah: mk),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    tooltip: 'Hapus',
                    icon: const Icon(Icons.delete),
                    onPressed: () => _konfirmasiHapus(context, mk),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

        return Scaffold(
      appBar: AppBar(
        title: const Text('Mata kuliah'),
        actions: [
          IconButton(
            tooltip: 'Cari materi',
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CariMateriScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Ringkasan belajar',
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RingkasanScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Jadwal pengingat',
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DaftarJadwalScreen()),
              );
            },
          ),
        ],
      ),
      body: isi,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah mata kuliah',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FormMataKuliahScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}