import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PdfTerpilih {
  final String path;
  final String judulSaran;

  PdfTerpilih({required this.path, required this.judulSaran});
}

class PdfService {
  Future<PdfTerpilih?> pilihDanSalin() async {
    final hasil = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (hasil.isEmpty || hasil.first.path == null) return null;

final sumber = File(hasil.first.path!);
    final folderApp = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(folderApp.path, 'materi_pdf'));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }

    final namaAsli = p.basename(sumber.path);
    final namaBaru = '${DateTime.now().millisecondsSinceEpoch}_$namaAsli';
    final tujuan = await sumber.copy(p.join(folder.path, namaBaru));

    final judulSaran =
        p.basenameWithoutExtension(namaAsli).replaceAll('_', ' ');
    return PdfTerpilih(path: tujuan.path, judulSaran: judulSaran);
  }

  Future<void> hapusFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  static String namaTampil(String path) {
    final nama = p.basename(path);
    final garis = nama.indexOf('_');
    return garis == -1 ? nama : nama.substring(garis + 1);
  }
}