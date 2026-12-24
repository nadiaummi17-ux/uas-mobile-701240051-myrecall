# MyRecall

Aplikasi Android untuk mengulang materi kuliah dari PDF dosen, berlatih soal, dan mengatur pengingat belajar. Dibangun dengan Flutter dan SQLite sebagai Proyek Akhir (UAS) Pemrograman Mobile.

## Masalah yang diselesaikan

Materi kuliah dari dosen berupa PDF tersebar di grup WhatsApp, folder unduhan, dan platform belajar. Mahasiswa sulit menemukannya kembali, lupa halaman terakhir yang dibaca, tidak punya tempat berlatih soal, dan tidak ada pengingat untuk mengulang. MyRecall mengumpulkan semuanya dalam satu aplikasi yang bekerja tanpa internet.

## Identitas

- **Nama:** UMMI NADIA
- **NIM:** 701240051
- **Kelas:** 5B
- **Mata kuliah:** Pemrograman Mobile (SIF65005), Program Studi Sistem Informasi, UIN Sulthan Thaha Saifuddin Jambi
- **Dosen pengampu:** Ahmad Nasukha, S.Hum., M.S.I.

## Fitur

- Mengelola mata kuliah (tambah, lihat, ubah, hapus dengan konfirmasi)
- Mengelola materi: pilih PDF dari HP, simpan salinannya di aplikasi
- Membaca PDF di dalam aplikasi, halaman terakhir tersimpan otomatis
- Menandai materi yang sudah selesai
- Membuat soal pilihan ganda beserta pembahasan untuk tiap materi
- Mengerjakan kuis dengan nilai dan pembahasan, serta riwayat nilai
- Jadwal pengingat belajar dengan notifikasi (sekali jalan atau tiap minggu)
- Pencarian materi berdasarkan judul
- Ringkasan belajar dengan grafik nilai kuis

## Screenshot

| | | |
|---|---|---|
| ![Daftar mata kuliah](screenshots/01-daftar-mata-kuliah.jpeg) | ![Form validasi](screenshots/02-form-validasi.jpeg) | ![Daftar materi](screenshots/03-daftar-materi.jpeg) |
| ![Baca PDF](screenshots/04-baca-pdf.jpeg) | ![Daftar soal](screenshots/05-daftar-soal.jpeg) | ![Kuis](screenshots/06-kuis.jpeg) |
| ![Hasil kuis](screenshots/07-hasil-kuis.jpeg) | ![Jadwal](screenshots/08-jadwal.jpeg) | ![Ringkasan](screenshots/09-ringkasan.jpeg) |

## Teknologi dan paket

- Flutter 3.47.4 dan Dart 3.13.3, Material 3
- Basis data: SQLite
- State management: Provider

| Paket | Fungsi | Sumber |
|---|---|---|
| provider | State management | pub.dev/packages/provider |
| sqflite | Basis data SQLite | pub.dev/packages/sqflite |
| path | Menyusun path berkas | pub.dev/packages/path |
| path_provider | Lokasi penyimpanan aplikasi | pub.dev/packages/path_provider |
| file_picker | Memilih berkas PDF | pub.dev/packages/file_picker |
| syncfusion_flutter_pdfviewer | Menampilkan PDF | pub.dev/packages/syncfusion_flutter_pdfviewer |
| flutter_local_notifications | Notifikasi pengingat | pub.dev/packages/flutter_local_notifications |
| timezone | Zona waktu untuk notifikasi | pub.dev/packages/timezone |
| flutter_launcher_icons (dev) | Membuat ikon aplikasi | pub.dev/packages/flutter_launcher_icons |

Aset: ikon aplikasi dibuat dengan bantuan AI (Claude) menggunakan skrip Python, lalu dipasang dengan flutter_launcher_icons. Tidak ada gambar atau font dari sumber lain.

## Cara menjalankan

1. Pasang Flutter 3.x dan Android SDK, lalu pastikan `flutter doctor` tanpa masalah pada Android toolchain. Di Windows, aktifkan Developer Mode.
2. Unduh proyek ini, lalu di folder proyek jalankan:

   ```
   flutter pub get
   flutter run
   ```

3. Sambungkan HP Android dengan USB debugging aktif, atau gunakan emulator.

Tidak ada konfigurasi Firebase atau API. Seluruh data tersimpan lokal di perangkat. Notifikasi memakai zona waktu WIB (Asia/Jakarta).

## Unduh dan video

- **APK release:** [GitHub Releases v1.0.0](https://github.com/nadiaummi17-ux/uas-mobile-701240051-myrecall/releases/tag/v1.0.0)
- **Video penjelasan:** [TAUTAN VIDEO]