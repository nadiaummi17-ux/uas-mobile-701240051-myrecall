import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../models/materi.dart';
import '../providers/materi_provider.dart';

class BacaPdfScreen extends StatefulWidget {
  final Materi materi;

  const BacaPdfScreen({super.key, required this.materi});

  @override
  State<BacaPdfScreen> createState() => _BacaPdfScreenState();
}

class _BacaPdfScreenState extends State<BacaPdfScreen> {
  late final MateriProvider _provider;
  late int _halaman;
  late final bool _fileAda;

  @override
  void initState() {
    super.initState();
    _provider = context.read<MateriProvider>();
    _halaman = widget.materi.halamanTerakhir;
    _fileAda = File(widget.materi.pathPdf).existsSync();
  }

  @override
  void dispose() {
    if (_fileAda) {
      _provider.simpanHalaman(widget.materi.id!, _halaman);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.materi.judul)),
      body: _fileAda
          ? SfPdfViewer.file(
              File(widget.materi.pathPdf),
              initialPageNumber: _halaman,
              onPageChanged: (PdfPageChangedDetails detail) {
                _halaman = detail.newPageNumber;
              },
            )
          : const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'File PDF tidak ditemukan.\nHapus materi ini lalu tambahkan lagi.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
    );
  }
}