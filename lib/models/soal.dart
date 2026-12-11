class Soal {
  final int? id;
  final int materiId;
  final String pertanyaan;
  final String opsiA;
  final String opsiB;
  final String opsiC;
  final String opsiD;
  final String jawabanBenar;
  final String? pembahasan;

  Soal({
    this.id,
    required this.materiId,
    required this.pertanyaan,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.opsiD,
    required this.jawabanBenar,
    this.pembahasan,
  });

  factory Soal.fromMap(Map<String, dynamic> map) {
    return Soal(
      id: map['id'] as int?,
      materiId: map['materi_id'] as int,
      pertanyaan: map['pertanyaan'] as String,
      opsiA: map['opsi_a'] as String,
      opsiB: map['opsi_b'] as String,
      opsiC: map['opsi_c'] as String,
      opsiD: map['opsi_d'] as String,
      jawabanBenar: map['jawaban_benar'] as String,
      pembahasan: map['pembahasan'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'materi_id': materiId,
      'pertanyaan': pertanyaan,
      'opsi_a': opsiA,
      'opsi_b': opsiB,
      'opsi_c': opsiC,
      'opsi_d': opsiD,
      'jawaban_benar': jawabanBenar,
      'pembahasan': pembahasan,
    };
  }
}