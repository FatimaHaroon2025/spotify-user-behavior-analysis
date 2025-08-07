<!--
README file for the Spotify User Behaviour Analysis project.  This document
summarises the purpose of the repository, describes the datasets and SQL
scripts included, and outlines key insights drawn from the analysis.  It
also provides basic instructions on how to replicate the analysis on your
own machine.
-->

# Spotify User Behaviour Analysis

This repository contains an exploratory SQL project analysing a **Spotify
user behaviour dataset**.  The goal is to uncover trends in how users of
different ages, genders and subscription plans interact with the platform.
The analysis was originally undertaken for a BAX 421 final project and
presented in the accompanying slide deck.  By publishing the code and
data here, others can replicate the analysis or build upon it for further
insights.

## Contents

| Item | Description |
| --- | --- |
| `user.csv` | Demographic information for each user (anonymised ID, age group and gender). |
| `listening_habit.csv` | Self‑reported listening frequency (e.g. “several times a week”) for music and podcasts. |
| `spotify_usage.csv` | Length of time the user has used Spotify and the devices they most commonly use (smartphone, laptop, smart speaker, etc.). |
| `subscription.csv` | Each user’s subscription plan (free/ad‑supported or premium), willingness to upgrade and preferred premium plan type and cost. |
| `music_preference.csv` | Users’ favourite music genre, preferred listening content (music vs podcast) and ratings of Spotify’s music recommendations on a 1–5 scale. |
| `podcast_preference.csv` | Users’ favourite podcast genre and format, preferred duration and satisfaction with podcast variety. |
| `BAX 421 Spotify Project Queries‑2‑1 (3).sql` | SQL script containing eight analytical queries used to answer the business questions described below. |
| `Spotify_PresentationDeck-1-2 (3).pptx` | Slide deck summarising the methodology and highlighting key findings and recommendations. |

> **Note:** The raw datasets were obtained from the
> [Kaggle Spotify User Behaviour Dataset](https://www.kaggle.com/datasets/lnferrison/spotify-user-behaviour
) (last updated 2023).  All personally identifiable information has been
> removed.

## Business Questions & Analysis

The SQL script answers eight business questions about Spotify users.  A
summary of each question and the high‑level insight is provided here.

1. **User distribution by plan, age and gender.**  Who uses free vs premium plans and how does this vary across age groups and genders?  
   • Females make up the largest share of users, particularly those aged 20–35.  
   • Across all ages, the 20–35 age bracket is the most represented.  
   • The highest overall user share belongs to 20–35 year‑old females.

2. **Top devices by subscription plan.**  Which devices (smartphones, computers, smart speakers, etc.) are most popular for free and premium users?  
   • For free (ad‑supported) users, smartphones vastly outnumber all other devices.  
   • Premium users also favour smartphones but exhibit a more balanced mix of laptops and smart speakers, suggesting a willingness to invest in higher‑end devices.

3. **Excellent recommendation ratings by plan and gender.**  Among users who rate Spotify’s music recommendations as “excellent” (rating ≥ 5), how do genders and plan types compare?  
   • Male premium subscribers yield the highest proportion of excellent ratings (~24 %), indicating high satisfaction.  
   • Free users contribute the largest volume of excellent ratings, particularly females.  
   • Improving recommendation quality for free users presents an opportunity to encourage premium upgrades.

4. **Average music recommendation rating by favourite genre.**  Which music genres receive the highest average recommendation ratings?  
   • Genres such as **K‑Pop** and mixes (“All”) receive the highest ratings, while traditional genres like **Rock** and **Old Songs** rate lowest.  
   • Ratings vary modestly across age groups, with some younger users favouring niche genres.

5. **Listening preferences by age.**  What do different age groups prefer to listen to (music vs podcasts) and which genres are most popular?  
   • Users aged 20–35, 35–60 and 60+ overwhelmingly prefer music, especially the **Melody** genre.  
   • Younger cohorts (6–12 and 12–20) lean toward podcasts, often in classical or educational themes, suggesting interest in narrative‑driven content.

6. **Top music genres across all users.**  When ranking genres by their average recommendation rating, which are the top performers?  
   • **K‑Pop** leads with an average rating of 4.25, followed by “All” (a mix of styles) and **Classical & Melody, Dance**.  
   • These genres appear to resonate widely and may benefit from additional curation and promotion.

7. **Overall ranking of music genres.**  Expanding on the previous question, all genres were ranked from highest to lowest average rating.  
   • Mid‑ranked genres such as **Electronic/Dance** (3.75) and **Pop** (3.73) show moderate satisfaction and may need more tailored recommendations.  
   • **Old Songs** (1.00) and **Rock** (2.75) have the lowest ratings, indicating a declining interest or mismatch with current user preferences.

8. **Most popular genre by time slot.**  For morning, afternoon and night listening sessions, which genres dominate?  
   • **Melody** is the favourite during the night, with a large majority of users listening to it as they wind down.  
   • **Classical** emerges as the top choice in the afternoon, perhaps reflecting a focus or productivity aid.  
   • In the morning, **Melody** again ranks highest, suggesting an uplifting way for users to start their day.

## Key Recommendations

Based on the insights summarised above, several actionable recommendations
were proposed in the presentation:

1. **Convert free users—especially females—to premium.**  Targeted marketing campaigns emphasising the high satisfaction among premium users may encourage upgrades.
2. **Personalise recommendations for free users.**  Improving recommendation quality for free users could both boost satisfaction and drive conversion to paid plans.
3. **Investigate 20–35‑year‑old users without stated preferences.**  Additional research is needed to understand why many in this cohort do not specify favourite genres or formats.
4. **Engage older audiences through podcast partnerships.**  Collaborating with podcast creators in genres such as history could help reach the 60+ demographic.
5. **Prioritise K‑Pop and promote melody‑focused playlists.**  Given K‑Pop’s strong performance and the popularity of melody, Spotify could curate special playlists and exclusive content to strengthen engagement.

## How to Reproduce the Analysis

To replicate the SQL analysis on your own machine:

1. **Import the data:**
   - Use your preferred relational database (e.g. MySQL, PostgreSQL or SQLite).
   - Create tables for `User`, `Listening_Habit`, `Spotify_Usage`, `Subscription`, `Music_Preference` and `Podcast_Preference` matching the columns in the CSV files.
   - Load the CSVs into the corresponding tables.  Most SQL engines support a `COPY` or `LOAD DATA` statement for CSV import.

2. **Execute the queries:**
   - Open `BAX 421 Spotify Project Queries‑2‑1 (3).sql` in your SQL client.
   - Ensure the database context is set to the one containing the loaded tables (e.g. `USE spotify_data;`).
   - Run each query to reproduce the results used in the presentation.  The script covers joins, window functions, ranking and aggregation techniques.

3. **Review the presentation:**
   - Open `Spotify_PresentationDeck-1-2 (3).pptx` with PowerPoint or a compatible viewer to see the charts and insights derived from the queries.

Feel free to adapt the SQL or extend the analysis—for example by exploring new age groups, devices or recommendation algorithms.  Pull requests and suggestions are welcome!
