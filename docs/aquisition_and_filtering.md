# Tahap 3: Akuisisi dan Penyaringan Data

## Cara Akuisisi

Metode: unduh manual dari Kaggle
Tanggal akuisisi: 28 november 2026
Berkas: 1 CSV, 8 MB
Lokasi data mentah: BigQuery `test-dlu-broooo.123.spotify_raw`

## Log Akuisisi

No | Langkah | Perintah | Hasil

1 | Unduh dataset | - | 1 berkas CSV

2 | Buat dataset BigQuery | Console: dataset `123` di project `test-dlu-broooo` | Dataset terbentuk

3 | Unggah CSV | Console: Create table > Upload, auto-detect | Tabel `spotify_raw`

4 | Verifikasi jumlah baris | `sql/storage/T4_01` | 114.000 baris

## Penyaringan Awal

Filter | Alasan | Sebelum | Sesudah

Kolom indeks pandas dibuang | Hanya nomor urut | 21 kolom | 20 kolom

## Catatan Proses

Repo GitHub dibuat setelah pengerjaan di BigQuery; artefak disalin ke repo secara bertahap.
