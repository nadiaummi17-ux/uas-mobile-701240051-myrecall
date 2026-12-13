import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/soal.dart';
import '../providers/soal_provider.dart';

class FormSoalScreen extends StatefulWidget {
  final int materiId;
  final Soal? soal;

  const FormSoalScreen({super.key, required this.materiId, this.soal});

  @override
  State<FormSoalScreen> createState() => _FormSoalScreenState();
}

class _FormSoalScreenState extends State<FormSoalScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _pertanyaanCtrl;
  late final TextEditingController _aCtrl;
  late final TextEditingController _bCtrl;
  late final TextEditingController _cCtrl;
  late final TextEditingController _dCtrl;
  late final TextEditingController _pembahasanCtrl;
  late String _jawaban;
  bool _menyimpan = false;

  bool get _modeUbah => widget.soal != null;

  @override
  void initState() {
    super.initState();
    final s = widget.soal;
    _pertanyaanCtrl = TextEditingController(text: s?.pertanyaan ?? '');
    _aCtrl = TextEditingController(text: s?.opsiA ?? '');
    _bCtrl = TextEditingController(text: s?.opsiB ?? '');
    _cCtrl = TextEditingController(text: s?.opsiC ?? '');
    _dCtrl = TextEditingController(text: s?.opsiD ?? '');
    _pembahasanCtrl = TextEditingController(text: s?.pembahasan ?? '');
    _jawaban = s?.jawabanBenar ?? 'A';
  }

  @override
  void dispose() {
    _pertanyaanCtrl.dispose();
    _aCtrl.dispose();
    _bCtrl.dispose();
    _cCtrl.dispose();
    _dCtrl.dispose();
    _pembahasanCtrl.dispose();
    super.dispose();
  }

  Widget _kolom(
    TextEditingController ctrl,
    String label,
    String? pesanWajib, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: maxLines > 1,
          border: const OutlineInputBorder(),
        ),
        validator: pesanWajib == null
            ? null
            : (value) {
                if ((value?.trim() ?? '').isEmpty) return pesanWajib;
                return null;
              },
      ),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _menyimpan = true);
    final provider = context.read<SoalProvider>();
    final navigator = Navigator.of(context);
    final pembahasan = _pembahasanCtrl.text.trim();

    final soal = Soal(
      id: widget.soal?.id,
      materiId: widget.materiId,
      pertanyaan: _pertanyaanCtrl.text.trim(),
      opsiA: _aCtrl.text.trim(),
      opsiB: _bCtrl.text.trim(),
      opsiC: _cCtrl.text.trim(),
      opsiD: _dCtrl.text.trim(),
      jawabanBenar: _jawaban,
      pembahasan: pembahasan.isEmpty ? null : pembahasan,
    );

    if (_modeUbah) {
      await provider.ubah(soal);
    } else {
      await provider.tambah(soal);
    }
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_modeUbah ? 'Ubah soal' : 'Tambah soal')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _kolom(_pertanyaanCtrl, 'Pertanyaan', 'Pertanyaan wajib diisi',
                  maxLines: 3),
              _kolom(_aCtrl, 'Pilihan A', 'Pilihan A wajib diisi'),
              _kolom(_bCtrl, 'Pilihan B', 'Pilihan B wajib diisi'),
              _kolom(_cCtrl, 'Pilihan C', 'Pilihan C wajib diisi'),
              _kolom(_dCtrl, 'Pilihan D', 'Pilihan D wajib diisi'),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: DropdownButtonFormField<String>(
                  initialValue: _jawaban,
                  decoration: const InputDecoration(
                    labelText: 'Jawaban benar',
                    border: OutlineInputBorder(),
                  ),
                  items: ['A', 'B', 'C', 'D']
                      .map((h) => DropdownMenuItem(
                            value: h,
                            child: Text('Jawaban $h'),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _jawaban = v);
                  },
                ),
              ),
              _kolom(_pembahasanCtrl, 'Pembahasan (opsional)', null,
                  maxLines: 3),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _menyimpan ? null : _simpan,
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