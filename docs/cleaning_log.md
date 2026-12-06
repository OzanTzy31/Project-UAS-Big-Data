# Tahap 5: Validasi dan Pembersihan (Prototipe SQL di BigQuery)

Catatan proses: tahap ini pertama kali dikerjakan sebagai prototipe di BigQuery SQL.
Iterasi berikutnya dicatat di commit terpisah.

## 5.1 Profiling

| Pemeriksaan | Hasil | Query |

| Jumlah baris raw | 114.000 | T4_01 |
| Sel kosong | 1 baris (artists, album_name, track_name) | T5_01 |
| Durasi <= 0 | 1 (baris yang sama dengan sel kosong) | T5_03, T5_05 |
| Tempo = 0 | 157 | T5_03 |
| Time signature = 0 | 163 | T5_03 |
| Popularity = 0 | 16.020 (14,05%), nilai valid, dipertahankan | T5_03 |
| Popularity di luar 0-100 | 0 | T5_03 |
| track_id unik | 89.741 dari 114.000 | T5_02 |
| Kombinasi track_id + genre unik | 113.550 (450 baris kembar persis) | T5_04 |

## 5.2 Aturan Validasi dan Penanganan

| No | Aturan | Dimensi | Pelanggaran | Penanganan | Alasan | Dampak |

| 1 | Kolom wajib tidak kosong | Kelengkapan | 1 baris | Hapus | Tanpa identitas lagu | 1 baris |
| 2 | Tidak ada baris kembar track_id + genre | Keunikan | 450 | Simpan 1 (popularity tertinggi) | Hindari hitung ganda | sekitar 450 |
| 3 | Durasi > 0 | Validitas | 1 (baris sama dengan no. 1) | Hapus | Durasi nol tidak mungkin | 0 tambahan |
| 4 | Tempo > 0 dan time signature > 0 | Validitas | 157 dan 163 | Hapus | BPM dan birama 0 tidak mungkin | sisa selisih |
| 5 | Popularity 0-100 | Validitas | 0 | Tidak ada | Lolos | 0 |
| 6 | Tidak ada kembar konten per genre (artis + judul + durasi) | Keunikan | 11.164 baris (ditemukan lewat T5_11, T5_12) | Simpan popularity tertinggi | Salinan playlist kompilasi dengan track_id berbeda | 11.164 |
| 7 | Satuan seragam | Konsistensi | duration_ms sulit dibaca | Tambah duration_min | Satu satuan, tanpa konversi ganda | 0 |

Popularity 0 sengaja tidak dihapus: nol adalah nilai valid, dan penghapusan membuat sampel bias ke lagu populer.
Total baris dibuang v1: 614 (114.000 ke 113.386). Rincian no. 4 adalah sisa hitungan, bukan ukuran langsung.

## 5.3 Metrik Kualitas Data

| Indikator | Sebelum | Sesudah v1 | Sesudah v2 |

| Jumlah baris | 114.000 | 113.386 | 102.222 |
| Sel kosong | 3 (1 baris) | 0 | 0 |
| Baris kembar track_id + genre | 450 | 0 | 0 |
| Baris kembar konten per genre | tidak diukur | 11.164 | 0 |
| Lagu unik (track_id) | 89.741 | 89.578 | tidak dipakai |
| Lagu unik (artis + judul + durasi) | tidak diukur | 82.924 | 82.924 |
| Popularity 0 | 14,05% | tidak diukur | 7,86% |
| Nilai di luar rentang | 1 + 157 + 163 (ada tumpang tindih) | 0 | 0 |
| Ukuran data | 23.49 MB | 23.34 MB | 21.05 MB |

## Iterasi 2: Pipeline Pandas dan Verifikasi Silang

Aturan cleaning dari prototipe SQL direplikasi di Pandas (Google Colab), lalu hasilnya
dimuat ke BigQuery sebagai `spotify_clean_v2_pandas`.

| Indikator         | Pandas  | BigQuery SQL |
| ----------------- | ------- | ------------ |
| raw               | 114.000 | 114.000      |
| clean v1          | 113.386 | 113.386      |
| clean v2          | 102.222 | 102.222      |
| lagu unik global  | 82.924  | 82.924       |
| popularity 0 (v2) | 7,86%   | 7,86%        |
