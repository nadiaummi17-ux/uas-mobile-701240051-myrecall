import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jadwal.dart';
import '../providers/jadwal_provider.dart';
import '../services/notifikasi_service.dart';
import '../utils/format.dart';
import 'form_jadwal_screen.dart';

class DaftarJadwalScreen extends StatefulWidget {
  const DaftarJadwalScreen({super.key});

  @override
  State<DaftarJadwalScreen> createState() => _DaftarJadwalScreenState();
}

class _DaftarJadwalScreenState extends State<DaftarJadwalScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<JadwalProvider>().muat();
      NotifikasiService.instance.mintaIzin();
    });
  }

  Future<void> _kirimUji() async {
    final messenger = ScaffoldMessenger.of(context);
    final izin = await NotifikasiService.instance.mintaIzin();
    if (!izin) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Izin notifikasi ditolak. Aktifkan di pengaturan HP.'),
        ),
      );
      return;
    }
    await NotifikasiService.instance.tampilkanUji();
  }

  Future<void> _konfirmasiHapus(Jadwal jadwal) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus jadwal?'),
        content: Text('"${jadwal.judul}" dan pengingatnya akan dihapus.'),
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

    final provider = context.read<JadwalProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await provider.hapus(jadwal);
    messenger.showSnackBar(const SnackBar(content: Text('Jadwal dihapus')));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JadwalProvider>();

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
            'Belum ada jadwal.\nKetuk tombol + untuk membuat pengingat belajar.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      isi = ListView.builder(
        itemCount: provider.daftar.length,
        itemBuilder: (context, index) {
          final j = provider.daftar[index];
          final keterangan = j.ulangMingguan
              ? 'Setiap ${namaHari(j.waktu)}, '
                  '${j.waktu.hour.toString().padLeft(2, '0')}.'
                  '${j.waktu.minute.toString().padLeft(2, '0')}'
              : formatTanggal(j.waktu);
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: Icon(
                j.ulangMingguan ? Icons.repeat : Icons.alarm,
              ),
              title: Text(j.judul),
              subtitle: Text(keterangan),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FormJadwalScreen(jadwal: j),
                  ),
                );
              },
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    value: j.aktif,
                    onChanged: (v) {
                      context.read<JadwalProvider>().setAktif(j, v);
                    },
                  ),
                  IconButton(
                    tooltip: 'Hapus',
                    icon: const Icon(Icons.delete),
                    onPressed: () => _konfirmasiHapus(j),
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
        title: const Text('Jadwal pengingat'),
        actions: [
          IconButton(
            tooltip: 'Kirim notifikasi uji',
            icon: const Icon(Icons.notifications_active),
            onPressed: _kirimUji,
          ),
        ],
      ),
      body: isi,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah jadwal',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormJadwalScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}