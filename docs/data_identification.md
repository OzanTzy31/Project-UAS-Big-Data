# Tahap 2: Identifikasi Data

## Sumber Data

Nama dataset: Spotify Tracks Dataset

Penyedia dan tautan: Kaggle, https://www.kaggle.com/datasets/maharshipandya/-spotify-tracks-dataset

Lisensi: Database: Open Database, Contents: © Original Authors

Rentang waktu: Tidak ada kolom tanggal. Popularity adalah snapshot, tanggal pengambilan

## Bukti 5V

Volume: 114.000 baris, 21 kolom di berkas (20 setelah indeks dibuang)

Velocity: Batch, snapshot statis

Variety: STRING, INT64, FLOAT64, BOOL; satu kolom semi-terstruktur

Veracity: ditemukan di Tahap 5 (baris kosong, tempo/time signature 0, baris kembar, genre kembar)

Value: Mendukung kurasi playlist, pembandingan genre, persiapan model popularitas

## Data Dictionary

| Kolom | Tipe | Deskripsi | Contoh |

| (indeks) | INT64 | Nomor baris pandas, dibuang | 0 |
| track_id | STRING | ID lagu di Spotify |5SuOikwiRyPMVoIQDJUgSV |
| artists | STRING | Nama artis, dipisah `;` | Ingrid Michaelson;ZAYN |
| album_name | STRING | Nama album | Comedy |
| track_name | STRING | Judul lagu | Comedy |
| popularity | INT64 | Skor popularitas 0-100 | 73 |
| duration_ms | INT64 | Durasi (milidetik) | 230666 |
| explicit | BOOL | Lirik eksplisit | FALSE |
| danceability | FLOAT64 | Kecocokan menari, 0-1 | 0.676 |
| energy | FLOAT64 | Intensitas, 0-1 | 0.461 |
| key | INT64 | Nada dasar (0=C, 1=C#, ...) | 1 |
| loudness | FLOAT64 | Kenyaringan rata-rata (dB) | -6.746 |
| mode | INT64 | 1 mayor, 0 minor | 0 |
| speechiness | FLOAT64 | Proporsi kata terucap, 0-1 | 0.143 |
| acousticness | FLOAT64 | Keyakinan akustik, 0-1 | 0.0322 |
| instrumentalness | FLOAT64 | Kemungkinan tanpa vokal, 0-1 | 1.01E-06 |
| liveness | FLOAT64 | Kemungkinan rekaman langsung, 0-1 | 0.358 |
| valence | FLOAT64 | Tingkat keceriaan, 0-1 | 0.715 |
| tempo | FLOAT64 | Tempo (BPM) | 87.917 |
| time_signature | INT64 | Birama per bar | 4 |
| track_genre | STRING | Genre lagu | acoustic |

Definisi fitur audio mengikuti dokumentasi Spotify; cocokkan dengan halaman dataset.
