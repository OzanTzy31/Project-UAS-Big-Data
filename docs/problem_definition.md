# Tahap 1: Evaluasi Kasus dan Definisi Masalah

## Latar Belakang

Platform streaming musik memiliki katalog lagu yang besar. Setiap lagu punya metadata dan fitur audio terukur. Kurator playlist, label, dan analis data perlu tahu faktor apa yang benar-benar berhubungan dengan popularitas lagu.

Dataset Spotify Tracks berisi 114.000 baris lagu dari 114 genre. Pemeriksaan awal
menunjukkan masalah kualitas data (lagu kembar dari playlist kompilasi dan label genre yang tumpang tindih), sehingga project ini juga menilai kualitas label genre.

## Pertanyaan Analisis dan KPI

Pertanyaan | KPI / Metrik | Jenis

Q1: Genre apa yang rata-rata popularitasnya tertinggi dan terendah? | AVG popularity per genre, jumlah lagu, % popularity 0 | Deskriptif

Q2: Apakah lagu explicit dan non-explicit berbeda dalam popularitas dan audio, dan apakah konsisten antar genre? | AVG popularity, energy, danceability, speechiness per status explicit; selisih per genre | Deskriptif + Diagnostik

Q3: Fitur audio apa yang paling berhubungan dengan popularitas? | CORR tiap fitur vs popularity | Diagnostik

## Tujuan dan Manfaat

Tujuan:
(1) memetakan popularitas antar genre,
(2) membandingkan explicit vs non-explicit,
(3) mengukur hubungan fitur audio dengan popularitas,
(4) menilai kualitas data dan label genre.

Manfaat: dasar bagi kurator playlist, label, dan analis data dalam membaca popularitas per genre dan menyiapkan data musik yang bersih.

## Justifikasi Pendekatan Big Data

Pertimbangan | Penjelasan

Keterbatasan alat konvensional | Dataset masih bisa dibuka di Excel/Pandas. Keterbatasan muncul pada proses berulang (dedup konten, korelasi 10 fitur, agregasi per genre) yang lebih rapi dan terulang bila berupa SQL dan tabel berlapis

Manfaat platform | BigQuery serverless dan columnar. Looker Studio terhubung langsung

Biaya | BigQuery Sandbox (gratis), seluruh query di bawah kuota
