-- Tablas MART para dashboards

-- 1. Impacto de playlists en streams
CREATE OR REPLACE TABLE `musica-analitycs-alison.mart.playlist_impact` AS
SELECT
  in_spotify_playlists,
  SUM(streams) AS total_streams
FROM `musica-analitycs-alison.prep.track_in_spotify_cast`
GROUP BY in_spotify_playlists;

-- 2. Streams por año
CREATE OR REPLACE TABLE `musica-analitycs-alison.mart.streams_by_year` AS
SELECT
  released_year,
  SUM(streams) AS total_streams
FROM `musica-analitycs-alison.prep.track_in_spotify_cast`
GROUP BY released_year
ORDER BY released_year;

-- 3. Top artistas por streams
CREATE OR REPLACE TABLE `musica-analitycs-alison.mart.top_artists` AS
SELECT
  artist_name,
  SUM(streams) AS total_streams
FROM `musica-analitycs-alison.prep.track_in_spotify_cast`
GROUP BY artist_name
ORDER BY total_streams DESC
LIMIT 20;
