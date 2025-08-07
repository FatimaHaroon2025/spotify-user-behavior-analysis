USE spotify_data;

###Joins & Unions based queries ###
#1. What is the percentage distribution of users across different subscription plans, grouped by gender and age group?
SELECT s.spotify_subscription_plan,u.Gender, u.Age,
COUNT(DISTINCT u.UserID) AS total_users,
ROUND((COUNT(DISTINCT u.UserID) * 100.0 / (
SELECT COUNT(DISTINCT UserID) 
FROM User)), 2) AS percentage_distribution
FROM Subscription s
JOIN User u ON s.UserID = u.UserID
GROUP BY s.spotify_subscription_plan, u.Gender, u.Age
ORDER BY s.spotify_subscription_plan, u.Gender, u.Age;

###ranking based query###
#2. What are the top 4 most used devices for each subscription plan?
WITH RankedDevices AS (SELECT 
s.spotify_subscription_plan, su.spotify_listening_device,
COUNT(*) AS device_count, 
RANK() OVER (PARTITION BY s.spotify_subscription_plan 
ORDER BY COUNT(*) DESC) AS device_rank
FROM Spotify_Usage su
JOIN Subscription s ON su.UserID = s.UserID
GROUP BY s.spotify_subscription_plan, su.spotify_listening_device)
SELECT spotify_subscription_plan, spotify_listening_device,
device_count
FROM RankedDevices
WHERE device_rank <= 4
ORDER BY spotify_subscription_plan, device_count DESC;

###case statements based query###

#3. What is the percentage of users in each subscription plan who rate music recommendations as excellent (rating ≥ 5), grouped by gender?
SELECT s.spotify_subscription_plan, u.Gender,
COUNT(CASE WHEN mp.music_recc_rating >= 5 THEN 1 END) AS excellent_ratings,
COUNT(*) AS total_users,
ROUND(COUNT(CASE WHEN mp.music_recc_rating >= 5 THEN 1 END) * 100.0 / COUNT(*),2) AS percentage_excellent_ratings
FROM Subscription s
JOIN User u ON s.UserID = u.UserID
JOIN Music_Preference mp ON s.UserID = mp.UserID
GROUP BY s.spotify_subscription_plan, u.Gender
ORDER BY s.spotify_subscription_plan, u.Gender;

###Sub query and partitioning based queries###

#4. Ranging from highest to lowest, what is the average music recommendation rating for each favorite music genre among users? 
WITH RankedPreferences AS (SELECT u.Age,
pp.fav_pod_genre AS podcast_genre,pp.preffered_pod_format AS podcast_format,
COUNT(DISTINCT u.UserID) AS total_users,
RANK() OVER (PARTITION BY u.Age ORDER BY COUNT(DISTINCT u.UserID) DESC) AS Ranking
FROM Podcast_Preference pp
JOIN User u ON pp.UserID = u.UserID
GROUP BY u.Age, pp.fav_pod_genre, pp.preffered_pod_format)
SELECT Age,podcast_genre,
podcast_format,total_users
FROM RankedPreferences
WHERE Ranking = 1
ORDER BY Age;

#5. What is the most popular listening preference in terms of genre  among users in different age groups? 
WITH RankedPreferences AS (SELECT u.Age,
mp.preferred_listening_content,mp.fav_music_genre,
COUNT(DISTINCT u.UserID) AS total_users,
RANK() OVER (PARTITION BY u.Age ORDER BY COUNT(DISTINCT u.UserID) DESC) AS Ranking
FROM Music_Preference mp
JOIN User u ON mp.UserID = u.UserID
GROUP BY u.Age, mp.preferred_listening_content, mp.fav_music_genre)
SELECT Age,preferred_listening_content,
fav_music_genre,total_users
FROM RankedPreferences
WHERE Ranking = 1
ORDER BY Age;

###window function (ranking) based query###

#6. Rank the favorite music genres based on their average music reccomendation rating across all users, and identify the top three.
WITH GenreRank AS (SELECT mp.fav_music_genre,
AVG(mp.music_recc_rating) AS avg_rating,
RANK() OVER (ORDER BY AVG(mp.music_recc_rating) DESC) AS Ranking
FROM Music_Preference mp
GROUP BY mp.fav_music_genre)
SELECT fav_music_genre, avg_rating, Ranking
FROM GenreRank
WHERE Ranking <= 3;

### Aggregate Functions and Grouped based query ###
#7.  Ranging from highest to lowest, what is the average music recommendation rating for each favorite music genre among users?
SELECT mp.fav_music_genre,
AVG(mp.music_recc_rating) AS avg_music_rating
FROM Music_Preference mp
GROUP BY mp.fav_music_genre
ORDER BY avg_music_rating DESC;

###window function (ranking) based query"
#8. What is the most popular music genre for each time slot, and how many users prefer it?
WITH RankedGenres AS (SELECT mp.music_time_slot,
mp.fav_music_genre,
COUNT(*) AS genre_count,
RANK() OVER (PARTITION BY mp.music_time_slot 
ORDER BY COUNT(*) DESC) AS Ranking
FROM Music_Preference mp
GROUP BY mp.music_time_slot, mp.fav_music_genre)
SELECT music_time_slot,
fav_music_genre AS most_popular_genre,
genre_count
FROM RankedGenres
WHERE Ranking = 1
ORDER BY music_time_slot;
