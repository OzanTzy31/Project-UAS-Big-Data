# Tahap 9: Pemanfaatan Hasil

## 9.1 Insight Utama

| No  | Temuan                                             | Bukti                                                                                                                                                                      | Makna atau Penyebab                                                                                                                                                            | Rekomendasi                                                        |
| --- | -------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------ |
| 1   | Genre sangat memengaruhi popularitas               | Tertinggi pop 60,19, terendah iranian 2,26 (T7_18). Tanpa nilai 0: pop 64,80, iranian 6,45 (T7_19)                                                                         | Rentang sekitar 58 poin. Iranian dan romance tetap terbawah di semua versi, 62 sampai 65% lagunya bernilai 0 (T7_28). Penyebab nilai 0 tidak dapat dipastikan dari dataset ini | Bandingkan performa lagu dalam genre yang sama, bukan lintas genre |
| 2   | Fitur audio lemah menjelaskan popularitas          | Terkuat instrumentalness -0,184 (-0,205 tanpa 0), loudness 0,102, danceability 0,096 (T7_23, T7_24)                                                                        | Faktor non-audio kemungkinan berperan. Ini dugaan, belum diuji                                                                                                                 | Jangan jadikan fitur audio satu-satunya dasar prediksi hit         |
| 3   | Efek explicit bergantung genre                     | Agregat 39,37 vs 34,71 (T7_21). Per genre: soul +20,76, latino +16,69; hip-hop -14,38, acoustic -14,14 (T7_26)                                                             | Agregat menutupi pola antar genre (Simpson's paradox). Explicit hanya sekitar 8,5% data                                                                                        | Analisis efek explicit selalu dipisah per genre                    |
| 4   | Banyak baris kembar konten dari playlist kompilasi | 82.924 lagu unik dari 113.386 baris, 26,87% kembar (T5_11). Dedup per genre membuang 11.164 baris (T5_14). Popularity 0 level lagu turun 10,43% ke 6,03% (T7_02 vs T7_20)  | Lagu sama muncul di banyak album kompilasi dengan track_id berbeda. Jazz paling terdampak, 490 dari 998 baris (T5_12)                                                          | Dedup berbasis konten (artis, judul, durasi), bukan hanya track_id |
| 5   | Label genre tidak bersih                           | songwriter = singer-songwriter, 1.000 dari 1.000 lagu (T7_10, T7_12). dub dan dubstep tumpang tindih 727 lagu (T7_12). Top-3 latin, latino, reggae, reggaeton sama (T7_27) | Dugaan: berasal dari proses pengumpulan data, bukan klasifikasi musik                                                                                                          | Validasi atau gabungkan genre kembar sebelum dipakai               |

## 9.2 Jawaban Pertanyaan Analisis

| Pertanyaan | Jawaban                                                                                                                                                                                                                              |
| ---------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Q1         | Tertinggi pop (60,19), pop-film (59,35), k-pop (58,77). Terendah iranian (2,26), romance (3,54). Tanpa nilai 0: pop (64,80), electro (61,95), house (60,82). Dua genre terbawah konsisten, urutan papan atas sensitif terhadap dedup |
| Q2         | Secara agregat explicit lebih populer (39,37 vs 34,71), lebih berenergi, lebih danceable, lebih banyak kata terucap, dan lebih pendek. Arah selisih berbalik di sejumlah genre, jadi tidak berlaku umum                              |
| Q3         | Semua hubungan lemah. Terkuat instrumentalness (negatif), lalu loudness dan danceability. Korelasi linear, bukan sebab-akibat                                                                                                        |

## 9.3 Rekomendasi Tindakan

1. Kurator playlist dan label: bandingkan popularitas dalam genre yang sama; perlakukan genre dengan nilai 0 tinggi (jazz, iranian, romance) sebagai kasus khusus.
2. Analis data: dedup berbasis konten sebelum analisis; pisahkan analisis level genre dan level lagu.
3. Penyedia dataset: sediakan ID lagu kanonik dan validasi label genre.
4. Pengembang model prediksi: lengkapi fitur audio dengan data artis dan pemutaran.

## 9.4 Keterbatasan dan Pengembangan

- Volume 114.000 baris (102.222 setelah cleaning).
- Tidak ada dimensi waktu; partisi waktu tidak dipakai.
- Popularity adalah satu snapshot; penyebab nilai 0 tidak dapat dipastikan.
- Label genre belum bersih; genre kembar terhitung ganda di A1, A1b, A7.
- Sampel explicit kecil (sekitar 8,5%).
- Korelasi hanya linear; tidak ada pemodelan ML.
- Clustering tidak menunjukkan selisih terukur pada tabel sekecil ini.
- Pengembangan: gabungkan dengan dataset Spotify yang punya kolom tahun untuk analisis tren; uji model prediksi.

## 9.5 Refleksi Etika

- Privasi: metadata publik, tanpa data pribadi pengguna.
- Lisensi: Database: Open Database, Contents: © Original Authors.
- Bias: data didominasi musik global, sehingga genre lokal atau niche tampak kurang populer karena cakupan. Popularitas tidak sama dengan kualitas.
- Keamanan: tidak ada kredensial di repo; dashboard mode lihat saja.
