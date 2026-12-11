class Jadwal {
  final int? id;
  final String judul;
  final int? materiId;
  final DateTime waktu;
  final bool ulangMingguan;
  final bool aktif;

  Jadwal({
    this.id,
    required this.judul,
    this.materiId,
    required this.waktu,
    this.ulangMingguan = false,
    this.aktif = true,
  });

  factory Jadwal.fromMap(Map<String, dynamic> map) {
    return Jadwal(
      id: map['id'] as int?,
      judul: map['judul'] as String,
      materiId: map['materi_id'] as int?,
      waktu: DateTime.parse(map['waktu'] as String),
      ulangMingguan: (map['ulang_mingguan'] as int) == 1,
      aktif: (map['aktif'] as int) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'materi_id': materiId,
      'waktu': waktu.toIso8601String(),
      'ulang_mingguan': ulangMingguan ? 1 : 0,
      'aktif': aktif ? 1 : 0,
    };
  }
}