-- Netflix Project

DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix
(
	show_id	VARCHAR(6),
	type VARCHAR(10),
	title VARCHAR(150),
	director VARCHAR(208),
	castS VARCHAR(1000),
	country	VARCHAR(150),
	date_added VARCHAR(50),
	release_year INTEGER,
	rating VARCHAR(10),
	duration VARCHAR(15),
	listed_in VARCHAR(100),
	description VARCHAR(250)
	
);

SELECT * FROM netflix;


SELECT 
COUNT(*) as total_content
FROM netflix;


SELECT 
DISTINCT type
FROM netflix;


-- 15 Business Problems

-- 1. Count the number of Movies vs TV shows

SELECT * FROM netflix;

SELECT 
	type,
	COUNT(*) AS total_content
FROM netflix
GROUP BY 1
Having type='Movie';


-- 2. Find the most common rating for movies and TV shows

SELECT 
	type,
	rating
FROM
(
SELECT 
	type,
	rating,
	COUNT(*) AS No_of_rating,
	RANK()OVER(PARTITION BY type ORDER BY COUNT(*) DESC) AS ranking
FROM netflix
GROUP BY 1,2
) AS t1
WHERE ranking = 1;


-- 3. List all movies released in a  specific year (eg: 2020)

-- filter 2020
-- movies

SELECT * FROM netflix;

SELECT * 
	FROM 
	netflix
WHERE 
	type='Movie'
	AND 
	release_year =2020


-- 4. Find the top 5 countries with the most content on Netflix

SELECT * FROM netflix;

 SELECT 
 	UNNEST(STRING_TO_ARRAY(country, ',')) as new_country ,
	 COUNT(*)
FROM netflix
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5


-- 5. Identify the Longest movie

SELECT * FROM netflix;


SELECT * 
FROM netflix
WHERE 
    type = 'Movie'
    AND CAST(SPLIT_PART(duration, ' ', 1) AS INTEGER ) = (
        SELECT MAX(CAST(SPLIT_PART(duration, ' ', 1) AS INTEGER))
        FROM netflix
        WHERE type = 'Movie'
    );


--6. Find content added in the last 5 years

SELECT * 
FROM netflix
 WHERE TO_DATE(date_added, 'Month DD,YYYY' ) >= CURRENT_DATE - INTERVAL '5 years'



-- 7. Find all the movie /TV shows by director 'Rajiv Chilaka'

SELECT * FROM netflix
WHERE director ILIKE '%Rajiv Chilaka%'



-- 8. List all TV shows with more than 5 seasons

SELECT * FROM netflix;

SELECT * FROM netflix 
	WHERE 
	type ='TV show'
	AND 
	SPLIT_PART( duration, ' ', 1)::numeric > 5


-- 9.Count the number of content items in each genre

SELECT * FROM netflix

SELECT
	UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS Genre,
	COUNT(show_id)
FROM netflix
GROUP BY 1;


-- 10. Find each year and the average numbers of content release by India on Netflix.
-- return top 5 year with highest avg content release.

SELECT * FROM netflix;

SELECT 
	EXTRACT(YEAR FROM(TO_DATE(date_added, 'Month DD,YYYY'))) as year,
	COUNT(*) as Count_of_releases,
	ROUND(COUNT(*)::numeric/(SELECT COUNT(*) FROM netflix WHERE country = 'India')::numeric * 100,2) AS Average 	
FROM netflix
WHERE Country ='India'
GROUP by 1
ORDER BY 3 DESC
LIMIT 5


-- 11. SELECT all movies that are documentaries

SELECT * FROM netflix
WHERE 
listed_in ILIKE '%documentaries%'



-- 12.Find all content without a director

SELECT * FROM netflix
WHERE director IS NULL


-- 13.Find how many movies actor Salman Khan appeared in last 10 years

SELECT * FROM netflix
WHERE casts ILIKE '%Salman Khan%'
AND 
release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10


-- 14.Find the top 10 actors who have appeared in the highest number of movies produced in INDIA

SELECT * FROM netflix

SELECT 
UNNEST(STRING_TO_ARRAY(casts, ',')),
COUNT(*)
FROM netflix
WHERE country ILIKE '%India%'
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10


-- 15. Categorize the content based on the presence of the keywords 'kill' and 'violence' in the description
-- friend. Label content containing these keywords as 'Bad' all other content as 'Good'. count how many items fall
-- into each category.


WITH new_table
AS(

SELECT *,
CASE 
	WHEN description ILIKE '%kill%' OR description ILIKE'%violence%' Then 'Bad_content'
	ELSE 'good_content'
END as Content_type
FROM netflix

)
SELECT Content_type,
COUNT(*)
FROM new_table
GROUP BY 1







