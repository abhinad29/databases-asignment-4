SELECT playlists.PlaylistId, playlists.Name,
ROUND(SUM(tracks.Milliseconds) / 3600000.0, 2) AS Hours
FROM playlists
JOIN playlist_track
ON playlists.PlaylistId = playlist_track.PlaylistId
JOIN tracks
ON playlist_track.TrackId = tracks.TrackId
GROUP BY playlists.PlaylistId, playlists.Name
HAVING Hours > 2;


-- We need to calculate the total length of each playlist in hours.
-- SELECT is used to choose the playlist id, playlist name, and total length.
-- SUM(tracks.Milliseconds) adds up the length of all tracks in each playlist.
-- We divide by 3,600,000 because 1 hour = 3,600,000 milliseconds.
-- ROUND(..., 2) is used to round the result to two decimal places.
-- FROM and JOIN are used to connect playlists to their tracks.
-- GROUP BY is required because we are using SUM() and want one result per playlist.
-- HAVING is used instead of WHERE because we are filtering after grouping.
-- We only show playlists that are longer than 2 hours.