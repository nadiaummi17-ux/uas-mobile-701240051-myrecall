class HasilKuis {
  final int? id;
  final int materiId;
  final int skor;
  final int jumlahSoal;
  final DateTime tanggal;

  HasilKuis({
    this.id,
    required this.materiId,
    required this.skor,
    required this.jumlahSoal,
    required this.tanggal,
  });

  factory HasilKuis.fromMap(Map<String, dynamic> map) {
    return HasilKuis(
      id: map['id'] as int?,
      materiId: map['materi_id'] as int,
      skor: map['skor'] as int,
      jumlahSoal: map['jumlah_soal'] as int,
      tanggal: DateTime.parse(map['tanggal'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'materi_id': materiId,
      'skor': skor,
      'jumlah_soal': jumlahSoal,
      'tanggal': tanggal.toIso8601String(),
    };
  }
}