-- Judul: T8_01_create_view_dash_korelasi
-- Tujuan: korelasi fitur audio vs popularity (popularity > 0), format baris per fitur untuk bar chart V5
CREATE OR REPLACE VIEW `test-dlu-broooo.123.v_dash_korelasi` AS
WITH d AS (
  SELECT * FROM `test-dlu-broooo.123.spotify_analytics_unique_v2`
  WHERE popularity > 0
)
SELECT 'instrumentalness' AS fitur, ROUND(CORR(instrumentalness, popularity), 3) AS korelasi FROM d UNION ALL
SELECT 'speechiness', ROUND(CORR(speechiness, popularity), 3) FROM d UNION ALL
SELECT 'durasi', ROUND(CORR(duration_min, popularity), 3) FROM d UNION ALL
SELECT 'liveness', ROUND(CORR(liveness, popularity), 3) FROM d UNION ALL
SELECT 'energy', ROUND(CORR(energy, popularity), 3) FROM d UNION ALL
SELECT 'tempo', ROUND(CORR(tempo, popularity), 3) FROM d UNION ALL
SELECT 'valence', ROUND(CORR(valence, popularity), 3) FROM d UNION ALL
SELECT 'acousticness', ROUND(CORR(acousticness, popularity), 3) FROM d UNION ALL
SELECT 'loudness', ROUND(CORR(loudness, popularity), 3) FROM d UNION ALL
SELECT 'danceability', ROUND(CORR(danceability, popularity), 3) FROM d;


-- Judul: T8_02_create_table_dash_explicit_per_genre
-- Tujuan: selisih popularity explicit vs non-explicit per genre (min. 30 lagu per kelompok) untuk V6
CREATE OR REPLACE TABLE `test-dlu-broooo.123.dash_explicit_per_genre` AS
WITH per_genre AS (
  SELECT track_genre, explicit, COUNT(*) AS jumlah_lagu, AVG(popularity) AS avg_pop
  FROM `test-dlu-broooo.123.spotify_analytics_v2`
  GROUP BY track_genre, explicit
)
SELECT
  e.track_genre,
  e.jumlah_lagu AS n_explicit,
  ne.jumlah_lagu AS n_non_explicit,
  ROUND(e.avg_pop - ne.avg_pop, 2) AS selisih
FROM per_genre AS e
JOIN per_genre AS ne ON e.track_genre = ne.track_genre
WHERE e.explicit = TRUE AND ne.explicit = FALSE
  AND e.jumlah_lagu >= 30 AND ne.jumlah_lagu >= 30;