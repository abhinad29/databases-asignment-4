SELECT COUNT(*) 
FROM (
    SELECT artists.ArtistId
    FROM artists
    JOIN albums
    ON artists.ArtistId = albums.ArtistId
    JOIN tracks
    ON albums.AlbumId = tracks.AlbumId
    JOIN media_types
    ON tracks.MediaTypeId = media_types.MediaTypeId
    WHERE media_types.Name LIKE '%MPEG%'
    GROUP BY artists.ArtistId
    HAVING COUNT(tracks.TrackId) >= 10
);


-- We want to find how many artists have published at least 10 MPEG tracks.
-- First, the inner query finds artists who have 10 or more MPEG tracks.
-- We group by ArtistId so we can count how many MPEG tracks each artist has.
-- HAVING is used because we are filtering based on a COUNT().
-- Then the outer query counts how many artists met that condition.
-- We use FROM ( ... ) because we first need to generate the list of qualifying artists,
-- and then count how many artists are in that list.