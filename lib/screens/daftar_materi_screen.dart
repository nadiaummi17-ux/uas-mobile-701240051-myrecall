import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mata_kuliah.dart';
import '../models/materi.dart';
import '../providers/materi_provider.dart';
import 'baca_pdf_screen.dart';
import 'form_materi_screen.dart';
import 'daftar_soal_screen.dart';

class DaftarMateriScreen extends StatefulWidget {
  final MataKuliah mataKuliah;

  const DaftarMateriScreen({super.key, required this.mataKuliah});

  @override
  State<DaftarMateriScreen> createState() => _DaftarMateriScreenState();
}

class _DaftarMateriScreenState extends State<DaftarMateriScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<MateriProvider>().muat(widget.mataKuliah.id!);
    });
  }

  Future<void> _konfirmasiHapus(Materi materi) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus materi?'),
        content: Text(
          '"${materi.judul}" dan file PDF-nya akan dihapus dari aplikasi.',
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

    if (ya != true || !mounted) return;

    final provider = context.read<MateriProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await provider.hapus(materi);
    messenger.showSnackBar(const SnackBar(content: Text('Materi dihapus')));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MateriProvider>();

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
              onPressed: () => provider.muat(widget.mataKuliah.id!),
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
            'Belum ada materi.\nKetuk tombol + untuk menambah PDF dari dosen.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      isi = ListView.builder(
        itemCount: provider.daftar.length,
        itemBuilder: (context, index) {
          final m = provider.daftar[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: Icon(
                m.selesai ? Icons.check_circle : Icons.picture_as_pdf,
              ),
              title: Text(
                m.judul,
                style: TextStyle(
                  decoration: m.selesai ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                m.selesai ? 'Selesai' : 'Halaman terakhir: ${m.halamanTerakhir}',
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BacaPdfScreen(materi: m),
                  ),
                );
              },
                            trailing: PopupMenuButton<String>(
                onSelected: (aksi) {
                  if (aksi == 'soal') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DaftarSoalScreen(materi: m),
                      ),
                    );
                  } else if (aksi == 'selesai') {
                    context.read<MateriProvider>().setSelesai(
                          m.id!,
                          !m.selesai,
                        );
                  } else if (aksi == 'ubah') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FormMateriScreen(
                          mataKuliahId: widget.mataKuliah.id!,
                          materi: m,
                        ),
                      ),
                    );
                  } else if (aksi == 'hapus') {
                    _konfirmasiHapus(m);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'soal',
                    child: Text('Latihan soal'),
                  ),
                  PopupMenuItem(
                    value: 'selesai',
                    child: Text(
                      m.selesai ? 'Tandai belum selesai' : 'Tandai selesai',
                    ),
                  ),
                  const PopupMenuItem(value: 'ubah', child: Text('Ubah')),
                  const PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                ],
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.mataKuliah.nama)),
      body: isi,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah materi',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FormMateriScreen(
                mataKuliahId: widget.mataKuliah.id!,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}