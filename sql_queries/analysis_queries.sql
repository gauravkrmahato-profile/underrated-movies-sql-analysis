/* PROJECT: Underrated Movie Analysis (The "Hidden Gems" Project)
AUTHOR: [Your Name]
DESCRIPTION: 
    This script analyzes movie ratings and tags to identify high-quality films 
    that were overlooked by the mass market (low vote count, high rating).
    
    Workflow:
    1. Data Import & Cleaning (Handling Referential Integrity)
    2. Exploratory Data Analysis (EDA)
    3. Advanced Pattern Mining (Window Functions & Complex Joins)
*/

-- 1. DATABASE & SCHEMA SETUP

CREATE DATABASE IF NOT EXISTS gems;
USE gems;

CREATE TABLE movies (
  movieId int NOT NULL,
  title varchar(200) NOT NULL,
  year int,
  genres varchar(200),
  PRIMARY KEY (movieId)
);

CREATE TABLE ratings (
  userId int NOT NULL,
  movieId int NOT NULL,
  rating int DEFAULT NULL,
  timestamp int, 
  PRIMARY KEY (userId, movieId),
  FOREIGN KEY (movieId) REFERENCES movies(movieId)
);

CREATE TABLE tags (
  userId int NOT NULL,
  movieId int NOT NULL,
  tag varchar(100) NOT NULL,
  timestamp int, 
  PRIMARY KEY (userId, movieId, tag),
  FOREIGN KEY (movieId) REFERENCES movies(movieId)
);

-- 2. DATA CLEANING
-- Enable local file loading (Update paths based on local environment)

SELECT @@local_infile;
SET GLOBAL LOCAL_INFILE = 1; -- Enable LOCAL_INFILE for data import

-- load data local infile 'path/to/movies.csv' into table movies fields terminated by ',' ignore 1 lines;
-- load data local infile 'path/to/ratings.csv' into table ratings fields terminated by ',' ignore 1 lines;
-- load data local infile 'path/to/tags.csv' into table tags fields terminated by ',' ignore 1 lines;

-- Remove orphan records (Referential Integrity Check)
DELETE FROM ratings WHERE movieId NOT IN (SELECT movieId FROM movies);
DELETE FROM tags WHERE movieId NOT IN (SELECT movieId FROM movies);

-- Remove unused columns for analysis
ALTER TABLE ratings DROP COLUMN timestamp;
ALTER TABLE tags DROP COLUMN timestamp;

-- 3. ANALYSIS

/* 1. Identify "Hidden Gems"
Criteria: Rating >= 4.0, Reviews between 10-30, Year 2000-2018
*/
SELECT m.title, m.year, 
AVG(r.rating) AS average_rating, COUNT(r.userId) AS review_count
FROM ratings AS r
INNER JOIN movies AS m ON r.movieId = m.movieId
GROUP BY m.title , m.year  
HAVING average_rating >= 4.0  -- Adjust as needed
  AND review_count BETWEEN 10 AND 30  -- Moderate review count
  AND m.year BETWEEN 2000 AND 2018 -- Specific year range
ORDER BY average_rating DESC
LIMIT 50;


/* 2. Genre Popularity
Identify genres with highest user interaction volume.
*/
SELECT m.genres,
AVG(r.rating) AS average_rating, COUNT(r.userId) AS review_count
FROM ratings AS r
INNER JOIN movies AS m ON r.movieId = m.movieId
GROUP BY m.genres 
ORDER BY review_count DESC
limit 15;

/* 3. Underrated Movies by Genre
Deep dive into specific genres (e.g., Comedy ) to identify high-rated 
titles that flew under the radar (High Rating, Low Review Count).
*/
SELECT m.title, m.genres,
AVG(r.rating) AS average_rating, COUNT(r.userId) AS review_count
FROM ratings AS r
INNER JOIN movies AS m ON r.movieId = m.movieId
GROUP BY m.title, m.genres 
HAVING m.genres = 'Comedy' -- Target most reviewed genre
AND average_rating >= 4.0 -- Adjust as needed
  AND review_count BETWEEN 10 AND 30 -- Moderate review count
ORDER BY average_rating DESC;



/*
4. 
Identify high-performing movies within a specific sub-genre tag.
*/
SELECT
  m.title,
  t.tag,
  AVG(r.rating) AS Average_rating,
  COUNT(DISTINCT r.userId) AS review_count
FROM ratings AS r
INNER JOIN tags AS t ON r.movieId = t.movieId
INNER JOIN movies AS m ON m.movieId = t.movieId
WHERE t.tag IN ('dark comedy') -- Target dark comedy tag
GROUP BY m.title , t.tag
HAVING Average_rating >= 4 -- Adjust as needed
ORDER BY review_count DESC, Average_rating DESC 
LIMIT 30;




