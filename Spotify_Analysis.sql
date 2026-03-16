CREATE DATABASE Spotify_Analysis;
USE Spotify_Analysis;
CREATE TABLE Spotify(
	date VARCHAR(50),
	Position INT, 
	song VARCHAR(150), 
	artist VARCHAR(100), 
	Popularity INT, 
	duration_ms INT, 
	album_type VARCHAR(100), 
	total_tracks INT, 
	release_date VARCHAR(100), 
	is_explicit VARCHAR(100), 
	album_cover_url VARCHAR(100)
);

DESCRIBE Spotify;
LOAD DATA INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Top-50-world.csv"
INTO TABLE Spotify
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(date, position, song, artist, popularity, duration_ms, album_type, total_tracks, release_date, is_explicit, album_cover_url);

UPDATE Spotify
SET date = STR_TO_DATE(date,'%m/%d/%Y');

UPDATE Spotify
SET release_date = STR_TO_DATE(release_date,'%m/%d/%Y')
WHERE release_date LIKE '%/%';

-- Top Performing Songs
SELECT song, artist, MAX(popularity) AS Max_Popularity FROM Spotify
GROUP BY song, artist 
ORDER BY Max_Popularity DESC
LIMIT 50;

-- Most Popular Artists
SELECT artist, AVG(popularity) AS Avg_Popularity FROM Spotify
GROUP BY artist 
ORDER BY Avg_Popularity DESC
LIMIT 10;

-- Songs Duration Analysis
SELECT AVG(duration_ms)/1000 AS avg_duration_seconds
FROM Spotify;

-- Explicit vs Non-Explicit Songs
SELECT is_explicit, COUNT(*) AS total_songs FROM Spotify
GROUP BY is_explicit;

-- Album Type Distribution
SELECT album_type, COUNT(*) AS Total_album_Type FROM Spotify 
GROUP BY album_type;

-- Songs Released Per Year
SELECT YEAR(release_date) AS year, COUNT(*) AS songs FROM Spotify
GROUP BY year
ORDER BY year;

-- Average Popularity by Year
SELECT YEAR(release_date) AS year, AVG(popularity) AS avg_popularity FROM Spotify
GROUP BY year
ORDER BY avg_popularity DESC;

-- Most Frequent Artists
SELECT artist, COUNT(*) AS song_count FROM Spotify
GROUP BY artist
ORDER BY song_count DESC
LIMIT 10;

-- Highest Ranked Songs
SELECT song, artist, position FROM Spotify
GROUP BY song, artist, position ORDER BY position ASC
LIMIT 50;

-- Popular Songs Duration Relationship
SELECT 
CASE
WHEN duration_ms < 180000 THEN 'Short Song'
WHEN duration_ms BETWEEN 180000 AND 240000 THEN 'Medium Song'
ELSE 'Long Song'
END AS duration_category,
AVG(popularity) AS avg_popularity
FROM Spotify
GROUP BY duration_category;

-- Average Popularity by Album Type
SELECT album_type, AVG(popularity) Avg_Popularity_by_Album_Type FROM Spotify
GROUP BY album_type 
ORDER BY AVG(popularity) DESC
LIMIT 10;

-- Top 10 Longest Songs
SELECT song , duration_ms FROM Spotify
GROUP BY song, duration_ms 
ORDER BY duration_ms DESC
LIMIT 10;

-- Top 10 Shortest Songs
SELECT song , duration_ms FROM Spotify
GROUP BY song, duration_ms 
ORDER BY duration_ms ASC
LIMIT 10;

-- Explicit Songs Popularity
SELECT is_explicit, AVG(popularity) AS avg_popularity FROM Spotify
GROUP BY is_explicit;

-- Songs with Popularity Above Average
SELECT song, popularity FROM Spotify
WHERE popularity > (SELECT AVG(popularity) FROM Spotify)
GROUP BY song, popularity
ORDER BY popularity DESC;

-- Artist with Explicit Songs
SELECT artist, COUNT(*) AS explicit_songs FROM Spotify
WHERE is_explicit = "TRUE"
GROUP BY artist
ORDER BY explicit_songs DESC;
-- Artist with Non-Explicit Songs
SELECT artist, COUNT(*) AS Non_explicit_songs FROM Spotify
WHERE is_explicit = "FALSE"
GROUP BY artist
ORDER BY Non_explicit_songs DESC;