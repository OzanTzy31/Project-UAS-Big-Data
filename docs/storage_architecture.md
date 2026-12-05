# Tahap 4: Ekstraksi dan Penyimpanan

## Arsitektur

Kaggle CSV -> BigQuery spotify -> spotify_clean -> spotify_clean_v2-> spotify_analytics_v2 / spotify_analytics_unique_v2 -> tabel dashboard -> Looker Studio

Pendekatan ELT: data dimuat mentah, ditransformasi di dalam platform. Tabel mentah tidak diubah.

## Lapisan Penyimpanan

| Lapisan | Tabel | Baris | Partisi / Cluster |

| Raw | spotify | 114.000 | Tidak ada |
| Clean v1 | spotify_clean | 113.386 | Cluster track_genre |
| Clean v2 | spotify_clean_v2 | 102.222 | Cluster track_genre |
| Analytics (genre) | spotify_analytics_v2 | 102.222 | Cluster track_genre |
| Analytics (lagu) | spotify_analytics_unique_v2 | 82.924 | Tanpa cluster |
| Dashboard | v_dash_korelasi, dash_explicit_per_genre | 10, 69 | Tidak ada |

Tabel v1 (spotify_analytics, spotify_analytics_unique) dipertahankan sebagai pembanding.

## Skema dan Bukti

Skema raw mengikuti data dictionary (20 kolom). Tabel analitik menambah duration_min dan 5 fitur turunan (25 kolom).

Screenshot di `screenshots/`: Explorer, Schema spotify, COUNT(\*) tiap tabel, tab Details.
