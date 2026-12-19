class NilaiKuis {
  final String judulMateri;
  final int nilai;
  final DateTime tanggal;

  NilaiKuis({
    required this.judulMateri,
    required this.nilai,
    required this.tanggal,
  });
}

class Ringkasan {
  final int totalMateri;
  final int materiSelesai;
  final int totalSoal;
  final int jumlahKuis;
  final double? rataRata;
  final List<NilaiKuis> kuisTerakhir;

  Ringkasan({
    required this.totalMateri,
    required this.materiSelesai,
    required this.totalSoal,
    required this.jumlahKuis,
    required this.rataRata,
    required this.kuisTerakhir,
  });
}