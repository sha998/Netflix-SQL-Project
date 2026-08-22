CREATE TABLE IF NOT EXISTS netflix_dataset
(
	show_id varchar(10),
	type_of_show varchar(200),
	title varchar(200),
	director varchar(280),
	casts_of_show varchar(1000),
	country	varchar(200),
	date_added varchar(80),
	release_year Int,
	rating varchar(90),
	duration	varchar(40),
	listed_in	varchar(100),
	description varchar(250)

);

Select * from netflix_dataset;

select * from netflix_dataset where show_id = 's17';

select count(*) as total_content from netflix_dataset;

select distinct type_of_show from netflix_dataset;

-- 15 Business Problems

-- 1. Count the number of Movies vs TV Shows
select type_of_show, count(*) as total_content from netflix_dataset group by type_of_show;

-- 2. Find the most common rating for movies and TV Shows
select type_of_show, rating from ( select type_of_show, rating, count(*), rank() over(partition by type_of_show order by count(*) desc) as ranking from netflix_dataset group by 1,2 order by 1,3 desc) as t1 where ranking = 1;

-- 3. List all the movies released in a specific year (e.g. 2020)
select title from netflix_dataset where type_of_show = 'Movie' and release_year = '2020' 

-- 4. Find the top 5 countries with the most content on Netflix
select unnest(string_to_array(country,',')) as new_country, count(show_id) as total_content from netflix_dataset group by new_country order by total_content desc limit 5;

-- 5. Identify the longest movie
select * from netflix_dataset where type_of_show = 'Movie' and duration = (select max(duration) from netflix_dataset);

-- 6. Find content added in the last 5 years
select * from netflix_dataset where to_date(date_added,'Month DD,YYYY')>= current_date - interval '5 Years';

-- 7. Find all the Movies/TV Shows by director Rajiv Chilaka
select title, type_of_show, director from netflix_dataset where director ilike '%Rajiv Chilaka%';

-- 8. List all TV shows with more than 5 seasons
select * from netflix_dataset where type_of_show = 'TV Show' and split_part(duration,' ',1)::numeric >5 ;

-- 9. Count the numer of content items in each genre 
select unnest(string_to_array(listed_in,',')) as genre,count(show_id) from netflix_dataset group by genre; 

-- 10. Find each year and the average number of content released by India on Netflix and return top 5 year with highest avg content release
select extract(year from to_date(date_added,'month DD,YYYY')) as year,count(*), count(*)::numeric/(select count(*) from netflix_dataset where country = 'India')::numeric*100 as avg_content_peryear from netflix_dataset where country = 'India' group by year;

-- 11. List all the movies which are documentaries
select * from netflix_dataset where type_of_show = 'Movie' and listed_in ilike '%Documentaries%';

-- 12. Find all content without a director
select * from netflix_dataset where director is null;

-- 13. Find how many movies had Salman Khan actor appearded in the last 10 years
select * from netflix_dataset where casts_of_show ilike '%Salman Khan%' and release_year>2016;

-- 14. Find the top 10 actors who have appeared in the highest number of movies produced in India
select unnest(string_to_array(casts_of_show,',')) as actors, count(*) as total_content from netflix_dataset where country ilike '%India%' group by actors order by total_content desc limit 10;

-- 15. Categorise the content based on the presence of the keywords 'kill' and 'violence' in the descriptive field. Label content containing these keywords as 'Bad' and all other content as 'Good'. Count how many items fall into each category
with new_table 
as 
(
select 
*,
     case
	 when 
	      description ilike '%kill%' or
	      description ilike '%violence%' then 'Bad Content'
		  else 'Good Content'
     end category  
from netflix_dataset  
)
select category , count(*) as total_content from new_table group by category;


