SELECT DISTINCT artists.Name
FROM artists
JOIN albums
ON artists.ArtistId = albums.ArtistId
WHERE LOWER(albums.Title) LIKE '%symphony%';


-- Find artists who have an album with the word "symphony" in the title
-- LOWER() makes the search case-insensitive