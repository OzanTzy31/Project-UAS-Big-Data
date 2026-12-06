-- T6_01_create_spotify_analytics
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_analytics`
CLUSTER BY track_genre AS
SELECT
  *,
  CASE
    WHEN popularity = 0 THEN 'Tidak populer'
    WHEN popularity <= 30 THEN 'Rendah'
    WHEN popularity <= 60 THEN 'Sedang'
    ELSE 'Tinggi'
  END AS popularity_group,
  CASE
    WHEN tempo < 90 THEN 'Lambat'
    WHEN tempo <= 120 THEN 'Sedang'
    ELSE 'Cepat'
  END AS tempo_group,
  CASE
    WHEN duration_min < 3 THEN 'Pendek'
    WHEN duration_min <= 5 THEN 'Sedang'
    ELSE 'Panjang'
  END AS duration_group,
  IF(valence >= 0.5, 'Ceria', 'Sendu') AS mood,
  ARRAY_LENGTH(SPLIT(artists, ';')) AS artist_count
FROM `test-dlu-broooo.123.spotify_clean`;

-- T6_02_create_spotify_analytics_unique
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_analytics_unique` AS
SELECT *
FROM `test-dlu-broooo.123.spotify_analytics`
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY track_id
  ORDER BY popularity DESC
) = 1;

-- T6_03_validasi_tabel_analitik
SELECT
  (SELECT COUNT(*) FROM `test-dlu-broooo.123.spotify_analytics`) AS baris_analytics,
  (SELECT COUNT(*) FROM `test-dlu-broooo.123.spotify_analytics_unique`) AS baris_unique,
  (SELECT COUNT(DISTINCT popularity_group) FROM `test-dlu-broooo.123.spotify_analytics`) AS jml_pop_group,
  (SELECT COUNTIF(artist_count IS NULL) FROM `test-dlu-broooo.123.spotify_analytics`) AS null_artist_count;

-- T6_04_create_spotify_analytics_v2
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_analytics_v2`
CLUSTER BY track_genre AS
SELECT
  *,
  CASE
    WHEN popularity = 0 THEN 'Tidak populer'
    WHEN popularity <= 30 THEN 'Rendah'
    WHEN popularity <= 60 THEN 'Sedang'
    ELSE 'Tinggi'
  END AS popularity_group,
  CASE
    WHEN tempo < 90 THEN 'Lambat'
    WHEN tempo <= 120 THEN 'Sedang'
    ELSE 'Cepat'
  END AS tempo_group,
  CASE
    WHEN duration_min < 3 THEN 'Pendek'
    WHEN duration_min <= 5 THEN 'Sedang'
    ELSE 'Panjang'
  END AS duration_group,
  IF(valence >= 0.5, 'Ceria', 'Sendu') AS mood,
  ARRAY_LENGTH(SPLIT(artists, ';')) AS artist_count
FROM `test-dlu-broooo.123.spotify_clean_v2`;

-- T6_05_create_spotify_analytics_unique_v2
CREATE OR REPLACE TABLE `test-dlu-broooo.123.spotify_analytics_unique_v2` AS
SELECT *
FROM `test-dlu-broooo.123.spotify_analytics_v2`
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY artists, track_name, duration_ms
  ORDER BY popularity DESC, track_id
) = 1;

-- T6_06_validasi_tabel_analitik_v2
SELECT
  (SELECT COUNT(*) FROM `test-dlu-broooo.123.spotify_analytics_v2`) AS baris_analytics_v2,
  (SELECT COUNT(*) FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`) AS baris_unique_v2,
  (SELECT COUNT(DISTINCT track_genre) FROM `test-dlu-broooo.123.spotify_analytics_v2`) AS jml_genre;