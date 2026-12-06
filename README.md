# Analisis Karakteristik Audio, Popularitas, dan Kualitas Label Genre pada Spotify Tracks

Project Individu Analisis Big Data.
Penulis: Fauzan Zulhanif Lubis.

## Ringkasan

114.000 lagu, 114 genre. Pipeline ELT di BigQuery: raw, clean, analytics, dashboard.
Cleaning dikerjakan sebagai prototipe SQL, lalu direplikasi di Pandas (Colab) dan diverifikasi silang (hasil identik, T5_15).

## Sumber Data

Spotify Tracks Dataset (Kaggle): https://www.kaggle.com/datasets/maharshipandya/-spotify-tracks-dataset. Lisensi: Database: Open Database, Contents: © Original Authors. CSV tidak disertakan di repo.

## Struktur

- docs/ dokumen per tahap, sql/ query per tahap, notebooks/ cleaning Pandas, screenshots/ bukti

## Cara Menjalankan Ulang

1. Unduh CSV, unggah ke BigQuery sebagai spotify.spotify_raw.
2. Jalankan sql/ berurutan (04 sampai 08).
3. Jalankan notebooks/05_cleaning_pandas.ipynb di Colab, lalu T5_15 untuk verifikasi.
4. Hubungkan Looker Studio ke tabel \*\_v2 dan tabel dashboard.

## Dashboard

https://datastudio.google.com/reporting/2f6543e9-da67-454d-9735-497f4af9fb73

## Catatan

Repo dibuat setelah pengerjaan awal di BigQuery; artefak disalin bertahap (lihat docs/worklog.md).
Tidak ada kredensial di repo. Penggunaan AI dicantumkan di laporan (Lampiran C).
