# Tahap 8: Visualisasi

Tautan dashboard (Anyone with the link): https://datastudio.google.com/reporting/2f6543e9-da67-454d-9735-497f4af9fb73

| No  | Visual                            | Grafik         | Alasan                    | Sumber analisis |
| --- | --------------------------------- | -------------- | ------------------------- | --------------- |
| V1  | 10 genre teratas (popularity > 0) | Bar horizontal | Ranking antar kategori    | A1b             |
| V2  | Sebaran kelompok popularitas      | Donut          | Proporsi                  | A2              |
| V3  | Explicit vs non-explicit          | Bar            | Perbandingan dua kelompok | A3              |
| V4  | Popularity per tempo x durasi     | Pivot heatmap  | Dua dimensi               | A4              |
| V5  | Korelasi fitur audio              | Bar            | Urutan kekuatan hubungan  | A5b             |
| V6  | Selisih explicit per genre        | Bar divergen   | Positif dan negatif       | A7              |
| V7  | Ringkasan angka                   | Scorecard      | Ukuran data               | tabel analitik  |

## Filter

Genre berlaku untuk V1 dan V6 (level genre). Explicit dan kelompok tempo berlaku untuk V2 sampai V4 (level lagu).
Kontrol hanya memengaruhi grafik dengan data source yang sama.

## Catatan

songwriter dan singer-songwriter identik, sehingga tampil ganda di V1.
Screenshot: lihat `screenshots/`.
