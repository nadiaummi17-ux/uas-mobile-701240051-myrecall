import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mata_kuliah.dart';
import '../providers/mata_kuliah_provider.dart';

class FormMataKuliahScreen extends StatefulWidget {
  final MataKuliah? mataKuliah;

  const FormMataKuliahScreen({super.key, this.mataKuliah});

  @override
  State<FormMataKuliahScreen> createState() => _FormMataKuliahScreenState();
}

class _FormMataKuliahScreenState extends State<FormMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _dosenCtrl;

  bool get _modeUbah => widget.mataKuliah != null;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: widget.mataKuliah?.nama ?? '');
    _dosenCtrl = TextEditingController(text: widget.mataKuliah?.dosen ?? '');
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _dosenCtrl.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<MataKuliahProvider>();
    final navigator = Navigator.of(context);
    final dosen = _dosenCtrl.text.trim();

    final mk = MataKuliah(
      id: widget.mataKuliah?.id,
      nama: _namaCtrl.text.trim(),
      dosen: dosen.isEmpty ? null : dosen,
    );

    if (_modeUbah) {
      await provider.ubah(mk);
    } else {
      await provider.tambah(mk);
    }
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah mata kuliah' : 'Tambah mata kuliah'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama mata kuliah',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final teks = value?.trim() ?? '';
                  if (teks.isEmpty) return 'Nama wajib diisi';
                  if (teks.length < 3) return 'Nama minimal 3 huruf';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dosenCtrl,
                decoration: const InputDecoration(
                  labelText: 'Dosen pengampu (opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _simpan,
                  child: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}