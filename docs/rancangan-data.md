# Rancangan data MyRecall

## mata_kuliah
| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER PK AUTOINCREMENT | |
| nama | TEXT NOT NULL | nama mata kuliah |
| dosen | TEXT | opsional |

## materi
| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER PK AUTOINCREMENT | |
| mata_kuliah_id | INTEGER FK | ke mata_kuliah.id, ON DELETE CASCADE |
| judul | TEXT NOT NULL | |
| path_pdf | TEXT NOT NULL | lokasi salinan PDF di folder aplikasi |
| ringkasan | TEXT | catatan singkat |
| halaman_terakhir | INTEGER DEFAULT 1 | |
| selesai | INTEGER DEFAULT 0 | 0 = belum, 1 = sudah |

## soal
| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER PK AUTOINCREMENT | |
| materi_id | INTEGER FK | ke materi.id, ON DELETE CASCADE |
| pertanyaan | TEXT NOT NULL | |
| opsi_a, opsi_b, opsi_c, opsi_d | TEXT NOT NULL | |
| jawaban_benar | TEXT NOT NULL | A, B, C, atau D |
| pembahasan | TEXT | |

## hasil_kuis
| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER PK AUTOINCREMENT | |
| materi_id | INTEGER FK | ke materi.id, ON DELETE CASCADE |
| skor | INTEGER NOT NULL | jumlah benar |
| jumlah_soal | INTEGER NOT NULL | |
| tanggal | TEXT NOT NULL | format ISO 8601 |

## jadwal
| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER PK AUTOINCREMENT | |
| judul | TEXT NOT NULL | |
| materi_id | INTEGER FK NULL | ke materi.id, ON DELETE SET NULL |
| waktu | TEXT NOT NULL | tanggal dan jam, ISO 8601 |
| ulang_mingguan | INTEGER DEFAULT 0 | 1 = ulang tiap minggu |
| aktif | INTEGER DEFAULT 1 | |

## Relasi
mata_kuliah 1 - N materi 1 - N soal
materi 1 - N hasil_kuis
materi 1 - N jadwal (opsional)