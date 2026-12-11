class MataKuliah {
  final int? id;
  final String nama;
  final String? dosen;

  MataKuliah({this.id, required this.nama, this.dosen});

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      dosen: map['dosen'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'nama': nama, 'dosen': dosen};
  }
}