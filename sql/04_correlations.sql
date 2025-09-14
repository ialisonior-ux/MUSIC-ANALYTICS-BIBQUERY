-- Análisis extra: correlación playlists vs streams
SELECT
  in_spotify_playlists,
  AVG(streams) AS avg_streams
FROM `musica-analitycs-alison.prep.track_in_spotify_cast`
GROUP BY in_spotify_playlists
ORDER BY avg_streams DESC;
