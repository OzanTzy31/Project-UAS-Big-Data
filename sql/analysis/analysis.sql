-- Judul: T7_01_A1_avg_popularity_per_genre
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity,
  RANK() OVER (ORDER BY AVG(popularity) DESC) AS peringkat
FROM `test-dlu-broooo.123.spotify_analytics`
GROUP BY track_genre
ORDER BY avg_popularity DESC;

-- Judul: T7_02_A2_sebaran_popularity_group
SELECT
  popularity_group,
  COUNT(*) AS jumlah_lagu,
  ROUND(COUNT(*) / SUM(COUNT(*)) OVER () * 100, 2) AS persen
FROM `test-dlu-broooo.123.spotify_analytics_unique`
GROUP BY popularity_group
ORDER BY jumlah_lagu DESC;

-- Judul: T7_03_A3_explicit_vs_non_explicit
SELECT
  explicit,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity,
  ROUND(AVG(energy), 3) AS avg_energy,
  ROUND(AVG(danceability), 3) AS avg_danceability,
  ROUND(AVG(speechiness), 3) AS avg_speechiness,
  ROUND(AVG(duration_min), 2) AS avg_durasi_menit
FROM `test-dlu-broooo.123.spotify_analytics_unique`
GROUP BY explicit;

-- Judul: T7_04_A4_popularity_per_tempo_dan_durasi
  tempo_group,
  duration_group,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics_unique`
GROUP BY tempo_group, duration_group
ORDER BY tempo_group, duration_group;

-- Judul: T7_05_A5_korelasi_fitur_vs_popularity
SELECT
  ROUND(CORR(danceability, popularity), 3) AS corr_danceability,
  ROUND(CORR(energy, popularity), 3) AS corr_energy,
  ROUND(CORR(loudness, popularity), 3) AS corr_loudness,
  ROUND(CORR(speechiness, popularity), 3) AS corr_speechiness,
  ROUND(CORR(acousticness, popularity), 3) AS corr_acousticness,
  ROUND(CORR(instrumentalness, popularity), 3) AS corr_instrumentalness,
  ROUND(CORR(liveness, popularity), 3) AS corr_liveness,
  ROUND(CORR(valence, popularity), 3) AS corr_valence,
  ROUND(CORR(tempo, popularity), 3) AS corr_tempo,
  ROUND(CORR(duration_min, popularity), 3) AS corr_durasi
FROM `test-dlu-broooo.123.spotify_analytics_unique`;

-- Judul: T7_06_A6_kolaborasi_dan_mood_vs_popularity
SELECT
  CASE
    WHEN artist_count = 1 THEN 'Solo'
    WHEN artist_count = 2 THEN 'Duo'
    ELSE 'Tiga artis atau lebih'
  END AS tipe_artis,
  mood,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics_unique`
GROUP BY tipe_artis, mood
ORDER BY tipe_artis, mood;

-- Judul: T7_07_A7_selisih_explicit_per_genre
WITH per_genre AS (
  SELECT
    track_genre,
    explicit,
    COUNT(*) AS jumlah_lagu,
    AVG(popularity) AS avg_pop
  FROM `test-dlu-broooo.123.spotify_analytics`
  GROUP BY track_genre, explicit
)
SELECT
  e.track_genre,
  e.jumlah_lagu AS n_explicit,
  ne.jumlah_lagu AS n_non_explicit,
  ROUND(e.avg_pop, 2) AS pop_explicit,
  ROUND(ne.avg_pop, 2) AS pop_non_explicit,
  ROUND(e.avg_pop - ne.avg_pop, 2) AS selisih
FROM per_genre AS e
JOIN per_genre AS ne
  ON e.track_genre = ne.track_genre
WHERE e.explicit = TRUE
  AND ne.explicit = FALSE
  AND e.jumlah_lagu >= 30
  AND ne.jumlah_lagu >= 30
ORDER BY selisih DESC;

-- Judul: T7_08_A8_top3_lagu_per_genre
SELECT
  track_genre,
  track_name,
  artists,
  popularity,
  ROW_NUMBER() OVER (
    PARTITION BY track_genre
    ORDER BY popularity DESC
  ) AS urutan
FROM `test-dlu-broooo.123.spotify_analytics`
QUALIFY urutan <= 3
ORDER BY track_genre, urutan;

-- Judul: T7_09_cek_popularity_nol_per_genre
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu,
  COUNTIF(popularity = 0) AS lagu_pop_nol,
  ROUND(COUNTIF(popularity = 0) / COUNT(*) * 100, 1) AS persen_pop_nol,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics`
GROUP BY track_genre
ORDER BY avg_popularity ASC
LIMIT 15;

-- Judul: T7_10_cek_songwriter_vs_singer_songwriter
SELECT
  COUNT(*) AS jumlah_track_id_sama
FROM `test-dlu-broooo.123.spotify_analytics` AS a
JOIN `test-dlu-broooo.123.spotify_analytics` AS b
  ON a.track_id = b.track_id
WHERE a.track_genre = 'songwriter'
  AND b.track_genre = 'singer-songwriter';

-- Judul: T7_11_A5b_korelasi_tanpa_popularity_nol
SELECT
  ROUND(CORR(danceability, popularity), 3) AS corr_danceability,
  ROUND(CORR(energy, popularity), 3) AS corr_energy,
  ROUND(CORR(loudness, popularity), 3) AS corr_loudness,
  ROUND(CORR(speechiness, popularity), 3) AS corr_speechiness,
  ROUND(CORR(acousticness, popularity), 3) AS corr_acousticness,
  ROUND(CORR(instrumentalness, popularity), 3) AS corr_instrumentalness,
  ROUND(CORR(liveness, popularity), 3) AS corr_liveness,
  ROUND(CORR(valence, popularity), 3) AS corr_valence,
  ROUND(CORR(tempo, popularity), 3) AS corr_tempo,
  ROUND(CORR(duration_min, popularity), 3) AS corr_durasi
FROM `test-dlu-broooo.123.spotify_analytics_unique`
WHERE popularity > 0;

-- Judul: T7_12_cek_genre_kembar
SELECT
  'songwriter vs singer-songwriter' AS pasangan,
  COUNT(*) AS track_id_sama
FROM `test-dlu-broooo.123.spotify_analytics` AS a
JOIN `test-dlu-broooo.123.spotify_analytics` AS b
  ON a.track_id = b.track_id
WHERE a.track_genre = 'songwriter' AND b.track_genre = 'singer-songwriter'
UNION ALL
SELECT
  'dub vs dubstep',
  COUNT(*)
FROM `test-dlu-broooo.123.spotify_analytics` AS a
JOIN `test-dlu-broooo.123.spotify_analytics` AS b
  ON a.track_id = b.track_id
WHERE a.track_genre = 'dub' AND b.track_genre = 'dubstep';

-- Judul: T7_13_A1b_avg_popularity_per_genre_tanpa_nol
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu_pop_positif,
  ROUND(AVG(popularity), 2) AS avg_popularity_tanpa_nol,
  RANK() OVER (ORDER BY AVG(popularity) DESC) AS peringkat
FROM `test-dlu-broooo.123.spotify_analytics`
WHERE popularity > 0
GROUP BY track_genre
ORDER BY avg_popularity_tanpa_nol DESC;

-- Judul: T7_14_perf_create_spotify_nocluster
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_analytics_nocluster` AS
SELECT *
FROM `test-dlu-broooo.123.spotify_analytics`;

-- Judul: T7_15_perf_filter_genre_nocluster
SELECT AVG(popularity) AS avg_pop
FROM `test-dlu-broooo.123.spotify_analytics_nocluster`
WHERE track_genre = 'jazz';

-- Judul: T7_16_perf_filter_genre_cluster
SELECT AVG(popularity) AS avg_pop
FROM `test-dlu-broooo.123.spotify_analytics`
WHERE track_genre = 'jazz';

-- Judul: T7_17_perf_select_star
SELECT *
FROM `test-dlu-broooo.123.spotify_analytics`
WHERE track_genre = 'jazz';

-- Judul: T7_18_A1_v2_avg_popularity_per_genre
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity,
  RANK() OVER (ORDER BY AVG(popularity) DESC) AS peringkat
FROM `test-dlu-broooo.123.spotify_analytics_v2`
GROUP BY track_genre
ORDER BY avg_popularity DESC;

-- Judul: T7_19_A1b_v2_avg_popularity_per_genre_tanpa_nol
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu_pop_positif,
  ROUND(AVG(popularity), 2) AS avg_popularity_tanpa_nol,
  RANK() OVER (ORDER BY AVG(popularity) DESC) AS peringkat
FROM `test-dlu-broooo.123.spotify_analytics_v2`
WHERE popularity > 0
GROUP BY track_genre
ORDER BY avg_popularity_tanpa_nol DESC;

-- Judul: T7_20_A2_v2_sebaran_popularity_group
SELECT
  popularity_group,
  COUNT(*) AS jumlah_lagu,
  ROUND(COUNT(*) / SUM(COUNT(*)) OVER () * 100, 2) AS persen
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
GROUP BY popularity_group
ORDER BY jumlah_lagu DESC;

-- Judul: T7_21_A3_v2_explicit_vs_non_explicit
SELECT
  explicit,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity,
  ROUND(AVG(energy), 3) AS avg_energy,
  ROUND(AVG(danceability), 3) AS avg_danceability,
  ROUND(AVG(speechiness), 3) AS avg_speechiness,
  ROUND(AVG(duration_min), 2) AS avg_durasi_menit
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
GROUP BY explicit;

-- Judul: T7_22_A4_v2_popularity_per_tempo_dan_durasi
SELECT
  tempo_group,
  duration_group,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
GROUP BY tempo_group, duration_group
ORDER BY tempo_group, duration_group;

-- Judul: T7_23_A5_v2_korelasi_fitur_vs_popularity
SELECT
  ROUND(CORR(danceability, popularity), 3) AS corr_danceability,
  ROUND(CORR(energy, popularity), 3) AS corr_energy,
  ROUND(CORR(loudness, popularity), 3) AS corr_loudness,
  ROUND(CORR(speechiness, popularity), 3) AS corr_speechiness,
  ROUND(CORR(acousticness, popularity), 3) AS corr_acousticness,
  ROUND(CORR(instrumentalness, popularity), 3) AS corr_instrumentalness,
  ROUND(CORR(liveness, popularity), 3) AS corr_liveness,
  ROUND(CORR(valence, popularity), 3) AS corr_valence,
  ROUND(CORR(tempo, popularity), 3) AS corr_tempo,
  ROUND(CORR(duration_min, popularity), 3) AS corr_durasi
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`;

-- Judul: T7_24_A5b_v2_korelasi_tanpa_popularity_nol
SELECT
  ROUND(CORR(danceability, popularity), 3) AS corr_danceability,
  ROUND(CORR(energy, popularity), 3) AS corr_energy,
  ROUND(CORR(loudness, popularity), 3) AS corr_loudness,
  ROUND(CORR(speechiness, popularity), 3) AS corr_speechiness,
  ROUND(CORR(acousticness, popularity), 3) AS corr_acousticness,
  ROUND(CORR(instrumentalness, popularity), 3) AS corr_instrumentalness,
  ROUND(CORR(liveness, popularity), 3) AS corr_liveness,
  ROUND(CORR(valence, popularity), 3) AS corr_valence,
  ROUND(CORR(tempo, popularity), 3) AS corr_tempo,
  ROUND(CORR(duration_min, popularity), 3) AS corr_durasi
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
WHERE popularity > 0;

-- Judul: T7_25_A6_v2_kolaborasi_dan_mood_vs_popularity
SELECT
  CASE
    WHEN artist_count = 1 THEN 'Solo'
    WHEN artist_count = 2 THEN 'Duo'
    ELSE 'Tiga artis atau lebih'
  END AS tipe_artis,
  mood,
  COUNT(*) AS jumlah_lagu,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
GROUP BY tipe_artis, mood
ORDER BY tipe_artis, mood;

-- Judul: T7_26_A7_v2_selisih_explicit_per_genre
WITH per_genre AS (
  SELECT
    track_genre,
    explicit,
    COUNT(*) AS jumlah_lagu,
    AVG(popularity) AS avg_pop
  FROM `test-dlu-broooo.123.spotify_analytics_v2`
  GROUP BY track_genre, explicit
)
SELECT
  e.track_genre,
  e.jumlah_lagu AS n_explicit,
  ne.jumlah_lagu AS n_non_explicit,
  ROUND(e.avg_pop, 2) AS pop_explicit,
  ROUND(ne.avg_pop, 2) AS pop_non_explicit,
  ROUND(e.avg_pop - ne.avg_pop, 2) AS selisih
FROM per_genre AS e
JOIN per_genre AS ne
  ON e.track_genre = ne.track_genre
WHERE e.explicit = TRUE
  AND ne.explicit = FALSE
  AND e.jumlah_lagu >= 30
  AND ne.jumlah_lagu >= 30
ORDER BY selisih DESC;

-- Judul: T7_27_A8_v2_top3_lagu_per_genre
SELECT
  track_genre,
  track_name,
  artists,
  popularity,
  ROW_NUMBER() OVER (
    PARTITION BY track_genre
    ORDER BY popularity DESC
  ) AS urutan
FROM `test-dlu-broooo.123.spotify_analytics_v2`
QUALIFY urutan <= 3
ORDER BY track_genre, urutan;

-- Judul: T7_28_cek_v2_popularity_nol_per_genre
SELECT
  track_genre,
  COUNT(*) AS jumlah_lagu,
  COUNTIF(popularity = 0) AS lagu_pop_nol,
  ROUND(COUNTIF(popularity = 0) / COUNT(*) * 100, 1) AS persen_pop_nol,
  ROUND(AVG(popularity), 2) AS avg_popularity
FROM `test-dlu-broooo.123.spotify_analytics_v2`
GROUP BY track_genre
ORDER BY avg_popularity ASC
LIMIT 15;
