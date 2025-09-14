-- Limpieza de datos RAW
CREATE OR REPLACE TABLE `musica-analitycs-alison.prep.track_in_spotify_clean` AS
SELECT
  track_id,
  track_name,
  SAFE_CAST(streams AS STRING) AS streams,
  in_spotify_playlists,
  in_spotify_charts,
  released_year,
  released_month,
  released_day
FROM `musica-analitycs-alison.raw.track_in_spotify`;
