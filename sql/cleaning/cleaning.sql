-- T5_01_profiling_null_per_kolom
SELECT
  COUNTIF(artists IS NULL) AS null_artists,
  COUNTIF(album_name IS NULL) AS null_album,
  COUNTIF(track_name IS NULL) AS null_track,
  COUNTIF(popularity IS NULL) AS null_popularity
FROM `test-dlu-broooo.123.spotify_raw`;

-- T5_02_cek_duplikat_track_id
SELECT COUNT(*) AS baris_total, COUNT(DISTINCT track_id) AS track_unik
FROM `test-dlu-broooo.123.spotify_raw`;

-- T5_03_cek_nilai_tidak_wajar
SELECT
  COUNTIF(duration_ms <= 0) AS durasi_nol,
  COUNTIF(tempo = 0) AS tempo_nol,
  COUNTIF(time_signature = 0) AS ts_nol,
  COUNTIF(popularity = 0) AS popularitas_nol,
  COUNTIF(popularity NOT BETWEEN 0 AND 100) AS popularitas_invalid
FROM `test-dlu-broooo.123.spotify_raw`;

-- T5_04_cek_duplikat_track_genre
SELECT
  COUNT(*) AS baris_total,
  COUNT(DISTINCT track_id) AS track_unik,
  COUNT(DISTINCT CONCAT(track_id, '|', track_genre)) AS kombinasi_track_genre
FROM `test-dlu-broooo.123.spotify_raw`;

-- T5_05_cek_baris_bermasalah
SELECT track_id, artists, track_name, duration_ms, tempo, time_signature
FROM `test-dlu-broooo.123.spotify_raw`
WHERE artists IS NULL OR duration_ms <= 0;

-- T5_06_cek_popularity_lintas_genre
SELECT track_id, COUNT(*) AS jml_genre,
       MIN(popularity) AS pop_min, MAX(popularity) AS pop_max
FROM `test-dlu-broooo.123.spotify_raw`
GROUP BY track_id
HAVING COUNT(*) > 1
ORDER BY jml_genre DESC
LIMIT 20;

-- T5_07_create_spotify_clean
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_clean`
CLUSTER BY track_genre AS
SELECT
  track_id, artists, album_name, track_name, popularity,
  duration_ms,
  ROUND(duration_ms / 60000, 2) AS duration_min,
  explicit, danceability, energy, `key`, loudness, mode,
  speechiness, acousticness, instrumentalness, liveness,
  valence, tempo, time_signature, track_genre
FROM `test-dlu-broooo.123.spotify_raw`
WHERE track_id IS NOT NULL
  AND track_name IS NOT NULL
  AND artists IS NOT NULL
  AND duration_ms > 0
  AND tempo > 0
  AND time_signature > 0
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY track_id, track_genre
  ORDER BY popularity DESC
) = 1;

-- T5_08_validasi_spotify_clean
SELECT
  COUNT(*) AS baris_clean,
  COUNT(DISTINCT track_id) AS track_unik,
  COUNT(DISTINCT CONCAT(track_id, '|', track_genre)) AS kombinasi
FROM `test-dlu-broooo.123.spotify_clean`;

-- T5_09_create_spotify_unique_track
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_unique_track` AS
SELECT *
FROM `test-dlu-broooo.123.spotify_clean`
QUALIFY ROW_NUMBER() OVER (PARTITION BY track_id ORDER BY popularity DESC) = 1;

-- T5_10_validasi_spotify_unique_track
SELECT COUNT(*) AS baris, COUNT(DISTINCT track_id) AS track_unik
FROM `test-dlu-broooo.123.spotify_unique_track`;

-- T5_11_cek_duplikat_konten_lagu
SELECT
  COUNT(*) AS baris_total,
  COUNT(DISTINCT CONCAT(artists, '|', track_name, '|', CAST(duration_ms AS STRING))) AS lagu_unik_konten
FROM `test-dlu-broooo.123.spotify_clean`;

-- T5_12_cek_duplikat_konten_per_genre
SELECT
  track_genre,
  COUNT(*) AS baris,
  COUNT(DISTINCT CONCAT(artists, '|', track_name, '|', CAST(duration_ms AS STRING))) AS unik_konten,
  COUNT(*) - COUNT(DISTINCT CONCAT(artists, '|', track_name, '|', CAST(duration_ms AS STRING))) AS baris_kembar
FROM `test-dlu-broooo.123.spotify_clean`
GROUP BY track_genre
ORDER BY baris_kembar DESC
LIMIT 15;

-- T5_13_create_spotify_clean_v2
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_clean_v2`
CLUSTER BY track_genre AS
SELECT *
FROM `test-dlu-broooo.123.spotify_clean`
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY track_genre, artists, track_name, duration_ms
  ORDER BY popularity DESC, track_id
) = 1;

-- T5_14_validasi_spotify_clean_v2
SELECT
  COUNT(*) AS baris_v2,
  COUNT(DISTINCT CONCAT(track_genre, '|', artists, '|', track_name, '|', CAST(duration_ms AS STRING))) AS unik_per_genre,
  COUNT(DISTINCT CONCAT(artists, '|', track_name, '|', CAST(duration_ms AS STRING))) AS unik_global,
  ROUND(COUNTIF(popularity = 0) / COUNT(*) * 100, 2) AS persen_pop_nol
FROM `test-dlu-broooo.123.spotify_clean_v2`;