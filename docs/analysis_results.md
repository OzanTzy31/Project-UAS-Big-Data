# Tahap 7: Analisis Data

## 7.1 Daftar Analisis

| No       | Pertanyaan                                        | Jenis      | Teknik                   | Kode (v2)    |
| -------- | ------------------------------------------------- | ---------- | ------------------------ | ------------ |
| A1 / A1b | Rata-rata popularity per genre (dengan / tanpa 0) | Deskriptif | GROUP BY, AVG, RANK      | T7_18, T7_19 |
| A2       | Sebaran kelompok popularitas                      | Deskriptif | GROUP BY, persentase     | T7_20        |
| A3       | Explicit vs non-explicit                          | Deskriptif | GROUP BY, AVG            | T7_21        |
| A4       | Popularity per tempo x durasi                     | Deskriptif | GROUP BY                 | T7_22        |
| A5 / A5b | Korelasi fitur vs popularity (dengan / tanpa 0)   | Diagnostik | CORR                     | T7_23, T7_24 |
| A6       | Kolaborasi dan mood                               | Diagnostik | CASE, AVG                | T7_25        |
| A7       | Selisih explicit per genre                        | Diagnostik | Self-JOIN, CTE           | T7_26        |
| A8       | Top 3 lagu per genre                              | Lanjutan   | Window function, QUALIFY | T7_27        |

## 7.2 Hasil dan Interpretasi (v2)

- A1/A1b (n = 102.222): tertinggi pop 60,19, pop-film 59,35, k-pop 58,77; terendah iranian 2,26, romance 3,54.
  Tanpa nilai 0: pop 64,80, electro 61,95, house 60,82. Dua genre terbawah konsisten; urutan papan atas
  sensitif terhadap dedup dan nilai 0.
- A2 (n = 82.924): Sedang 46,18%, Rendah 37,37%, Tinggi 10,42%, Tidak populer 6,03%.
- A3 (explicit 7.056, non-explicit 75.868): popularity 39,37 vs 34,71; energy 0,721 vs 0,628;
  danceability 0,624 vs 0,555; speechiness 0,216 vs 0,077; durasi 3,44 vs 3,90 menit.
- A4: durasi Sedang tertinggi di semua tempo (36,14 sampai 37,35); Panjang terendah (29,41 sampai 32,60).
- A5/A5b: semua korelasi lemah. Terkuat instrumentalness -0,184 (-0,205 tanpa 0), loudness 0,102, danceability 0,096.
  Korelasi linear, bukan sebab-akibat.
- A6: rata-rata 34,55 sampai 38,34. Selisih mood hanya mencolok pada tiga artis atau lebih (38,34 vs 34,61).
- A7 (min. 30 lagu per kelompok): arah berbeda antar genre; soul +20,76, latino +16,69, country +14,90;
  hip-hop -14,38, acoustic -14,14, garage -8,24.
- A8: puncak Unholy (100) di dance dan pop. Beberapa genre memuat top-3 yang sama (latin, latino, reggae, reggaeton).

## Perbandingan v1 vs v2

| Indikator                          | v1      | v2      |
| ---------------------------------- | ------- | ------- |
| Baris clean                        | 113.386 | 102.222 |
| Lagu unik                          | 89.578  | 82.924  |
| Popularity 0 level lagu            | 10,43%  | 6,03%   |
| Selisih popularity explicit vs non | +4,04   | +4,66   |
| Korelasi terkuat (A5)              | -0,129  | -0,184  |

## Verifikasi

- Popularity 0 per genre (T7_09, T7_28): iranian 65,0% dan romance 61,7% hampir tidak berubah setelah dedup.
- songwriter = singer-songwriter: 1.000 dari 1.000 lagu (T7_10, T7_12). dub vs dubstep: 727 lagu (T7_12).

## 7.3 Performa dan Optimasi

| Teknik                               | Data diproses              | Catatan                                |
| ------------------------------------ | -------------------------- | -------------------------------------- |
| Tanpa cluster, 1 kolom (T7_15)       | 1,85 MB (estimasi), 169 ms | pembanding                             |
| Cluster track_genre, 1 kolom (T7_16) | 1,85 MB (estimasi), 163 ms | tidak ada selisih terukur; tabel kecil |
| Cluster, SELECT \* (T7_17)           | 27,62 MB (estimasi)        | sekitar 15x lebih besar                |

Angka adalah estimasi sebelum run ("This query will process").
