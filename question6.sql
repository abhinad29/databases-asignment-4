SELECT DISTINCT artists.Name
FROM artists
JOIN albums
ON artists.ArtistId = albums.ArtistId
JOIN tracks
ON albums.AlbumId = tracks.AlbumId
JOIN media_types
ON tracks.MediaTypeId = media_types.MediaTypeId
JOIN playlist_track
ON tracks.TrackId = playlist_track.TrackId
JOIN playlists
ON playlist_track.PlaylistId = playlists.PlaylistId
WHERE media_types.Name LIKE '%MPEG%'
AND playlists.Name IN ('Brazilian Music', 'Grunge');


-- Find artists who have MPEG tracks
-- Only include tracks that appear in the Brazilian Music or Grunge playlists
-- Join artists, albums, tracks, media types, and playlists
