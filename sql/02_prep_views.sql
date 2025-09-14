-- Preparación de datos (casting y limpieza extra)
CREATE OR REPLACE TABLE `musica-analitycs-alison.prep.track_in_spotify_cast` AS
SELECT
  track_id,
  track_name,
  SAFE_CAST(streams AS INT64) AS streams,
  SAFE_CAST(in_spotify_playlists AS INT64) AS in_spotify_playlists,
  SAFE_CAST(in_spotify_charts AS INT64) AS in_spotify_charts,
  released_year
FROM `musica-analitycs-alison.prep.track_in_spotify_clean`
WHERE SAFE_CAST(streams AS INT64) IS NOT NULL;
