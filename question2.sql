SELECT albums.Title, artists.Name
FROM albums
JOIN artists
ON albums.ArtistId = artists.ArtistId
WHERE albums.Title IS NOT NULL
AND artists.Name IS NOT NULL;


-- Get each album title and the name of the artist who created it
-- Join albums and artists using ArtistId
