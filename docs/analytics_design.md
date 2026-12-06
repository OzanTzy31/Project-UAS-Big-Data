# Tahap 6: Agregasi dan Representasi Data

## 6.1 Fitur Turunan

| Fitur            | Aturan                                                      | Tujuan                     |
| ---------------- | ----------------------------------------------------------- | -------------------------- |
| duration_min     | duration_ms / 60000                                         | Satuan mudah dibaca        |
| popularity_group | 0 = Tidak populer; 1-30 Rendah; 31-60 Sedang; 61-100 Tinggi | Segmentasi popularitas     |
| tempo_group      | <90 Lambat; 90-120 Sedang; >120 Cepat                       | Bandingkan per kecepatan   |
| duration_group   | <3 menit Pendek; 3-5 Sedang; >5 Panjang                     | Pola durasi vs popularitas |
| mood             | valence >= 0,5 Ceria, selain itu Sendu                      | Analisis suasana lagu      |
| artist_count     | jumlah artis (dipisah ";")                                  | Pengaruh kolaborasi        |

Batas kelompok adalah pilihan penulis, bukan standar baku.

## 6.2 Integrasi Data

Sumber tunggal, tanpa JOIN antar dataset. JOIN dipakai di dalam analisis A7 (self-join per genre).
Dataset Spotify yang memiliki kolom tahun dicatat sebagai pengembangan, bukan hasil.

## 6.3 Desain Tabel Analitik

| Aspek         | spotify_analytics_v2                    | spotify_analytics_unique_v2    |
| ------------- | --------------------------------------- | ------------------------------ |
| Granularitas  | satu lagu di satu genre                 | satu lagu (artis+judul+durasi) |
| Baris         | 102.222                                 | 82.924                         |
| Kolom         | 25 Kolom                                | 25 Kolom                       |
| Cluster       | track_genre                             | tidak ada                      |
| Dipakai untuk | analisis per genre                      | analisis per lagu              |
| Partisi       | tidak dipakai (tidak ada kolom tanggal) | -                              |

Validasi (T6_06): 102.222 baris, 82.924 lagu unik, 114 genre.
Tabel v1 dipertahankan sebagai pembanding.
