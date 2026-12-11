class Materi {
  final int? id;
  final int mataKuliahId;
  final String judul;
  final String pathPdf;
  final String? ringkasan;
  final int halamanTerakhir;
  final bool selesai;

  Materi({
    this.id,
    required this.mataKuliahId,
    required this.judul,
    required this.pathPdf,
    this.ringkasan,
    this.halamanTerakhir = 1,
    this.selesai = false,
  });

  factory Materi.fromMap(Map<String, dynamic> map) {
    return Materi(
      id: map['id'] as int?,
      mataKuliahId: map['mata_kuliah_id'] as int,
      judul: map['judul'] as String,
      pathPdf: map['path_pdf'] as String,
      ringkasan: map['ringkasan'] as String?,
      halamanTerakhir: map['halaman_terakhir'] as int,
      selesai: (map['selesai'] as int) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mata_kuliah_id': mataKuliahId,
      'judul': judul,
      'path_pdf': pathPdf,
      'ringkasan': ringkasan,
      'halaman_terakhir': halamanTerakhir,
      'selesai': selesai ? 1 : 0,
    };
  }
}