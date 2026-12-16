
# Social Media Analytics Using SQL

## Project Overview

This project focuses on analyzing social media platform data using SQL.

The objective is to extract meaningful business insights about user activity, post engagement, trending hashtags, followers, influencers, and country-wise performance.

The project uses MySQL to perform data analysis through joins, aggregate functions, subqueries, Common Table Expressions (CTEs), and window functions.

## Tools and Technologies

- MySQL 8.0+
- MySQL Workbench
- SQL

## Dataset Description

The project uses a synthetic social media analytics dataset.

The database name is `Social_Media`.

It contains seven relational tables:

| Table | Description |
|---|---|
| users | User information |
| posts | Posts created by users |
| comments | Comments on posts |
| likes | Likes received by posts |
| followers | User follow relationships |
| hashtags | Hashtag information |
| post_hashtags | Relationship between posts and hashtags |

## Database Relationships

- One user can create multiple posts.
- One post can receive multiple likes.
- One post can receive multiple comments.
- Users can follow other users.
- One post can contain multiple hashtags.
- Hashtags can be associated with multiple posts.

### Followers Table Convention

In the `followers` table:

- `user_id` represents the account being followed.
- `follower_user_id` represents the user who follows that account.

## Project Folder Structure

```text
Social-Media-Analytics-SQL/
│
├── setup_database.sql
├── analysis_queries.sql
└── README.md
```

## How to Run the Project

### Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/Social-Media-Analytics-SQL.git
```

### Step 2: Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### Step 3: Create and Load the Database

Open `setup_database.sql` and execute the complete script.

This creates the `Social_Media` database, creates the seven tables, and inserts the dataset records.

Run this setup script once on a fresh database.

### Step 4: Verify the Database

```sql
USE Social_Media;

SHOW TABLES;

SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM posts;
```

### Step 5: Execute Analysis Queries

Open `analysis_queries.sql` and execute the queries individually.

Review the output of each query to understand the insights.

## Business Questions Solved

### 1. Most Active Users
Identifies the top 10 users based on the combined number of posts and comments.

### 2. Most Liked Posts and Creators
Finds the posts receiving the highest number of likes and identifies their creators.

### 3. Top Countries by Average Engagement
Identifies countries with the highest average likes per post.

### 4. Trending Hashtags
Finds hashtags used in more than 20 posts.

### 5. Top Influencers
Identifies users with the highest number of followers.

### 6. Followers Who Never Interacted
Finds users who follow other accounts but have never liked or commented on posts.

### 7. Hashtags with Highest Engagement
Calculates total likes and comments associated with each hashtag.

### 8. Busiest Posting Hours and Days
Identifies the hours and weekdays with the highest posting activity.

### 9. Inactive Users
Identifies users who have never posted, liked, or commented.

### 10. Top Countries with Most Influencers
Identifies countries containing the largest number of top-followed users.

## Bonus Analysis

- Average interactions per post.
- Mutual follower relationships.
- Most-used hashtags by the top five influencers.
- Country-wise engagement leaderboard.

## SQL Concepts Used

- SELECT and WHERE
- ORDER BY and GROUP BY
- Aggregate functions: COUNT, SUM, AVG
- INNER JOIN and LEFT JOIN
- Self JOIN
- Subqueries
- Common Table Expressions (CTEs)
- EXISTS and NOT EXISTS
- CASE and COALESCE
- Date and time functions
- Window functions: NTILE()

## Logic behind the 10 SQL questions
| **Question** |	| **Logic used** |	| **SQL concepts** |
|---|---|---|
|Q1. Most Active Users|	|Count the number of posts and comments made by each user separately. Add both counts and sort users by total activity in descending order. Display the top 10.|	|CTE, LEFT JOIN, COUNT, COALESCE, ORDER BY|
|Q2. Most Liked Posts	Join posts with users and likes.| |Count the likes received by each post, then sort by the highest number of likes.|	|JOIN, LEFT JOIN, COUNT, GROUP BY|
|Q3. Top Countries by Average Engagement	First calculate the number of likes received by each post.| |Then connect posts to their creators and group the results by country to calculate average likes per post.|	|CTE, LEFT JOIN, AVG, GROUP BY|
|Q4. Trending Hashtags	Join hashtags with the post_hashtags table.| |Count how many distinct posts use each hashtag and filter hashtags used in more than 20 posts.|	|JOIN, COUNT DISTINCT, GROUP BY, HAVING|
|Q5. Top Influencers	Join users with the followers table and count the followers for each user.| |Sort the users based on follower count and select the top 10.|	|LEFT JOIN, COUNT, GROUP BY, ORDER BY|
|Q6. Followers Who Never Interacted| |Identify users who follow at least one account.Then exclude users who have liked or commented on any post.|	|EXISTS, NOT EXISTS, Subqueries|
|Q7. Hashtags with Highest Engagement	Calculate likes and comments for every post.| |Connect the post engagement results with hashtags and calculate total engagement for each hashtag.|	|CTE, JOIN, COUNT DISTINCT, SUM|
|Q8. Busiest Posting Hours or Days	Extract the hour and weekday from the post creation timestamp.| |Count posts for each hour and weekday to identify peak posting times.|	|HOUR(), DAYNAME(), DAYOFWEEK(), GROUP BY|
|Q9. Inactive Users|	|Identify users who do not have any posts, likes, or comments by checking the three activity tables.|	|NOT EXISTS, Subqueries|
|Q10. Top Countries with Most Influencers|	|Calculate followers for every user, rank users into 10 groups using NTILE(10), select the top group, and count influencers country-wise.|	|CTE, LEFT JOIN, NTILE(), GROUP BY|
## Logic behind the 4 bonus questions
| **Bonus** |	| **Logic used** |	| **SQL concepts** |
|---|---|---|
|1. Engagement per Post|	|Calculate total likes and comments for each creator and divide the total interactions by their number of posts.|	|CTE, JOIN, COUNT, NULLIF|
|2. Mutual Followers|	|Self-join the followers table to find pairs where both users follow each other.|	|Self JOIN|
|3. Most Used Hashtags by Top 5 Influencers|	|Identify the five users with the highest follower counts, find their posts, and count the hashtags used in those posts.|	|CTE, JOIN, ORDER BY, LIMIT|
|4. Country-wise Engagement Leaderboard| |Calculate total posts, likes, and comments for each user, then aggregate those values by country and rank countries by engagement.|	|CTE, LEFT JOIN, SUM, GROUP BY|
## Important concepts to understand for your project
These are the most important concepts you may be asked about during an interview.
1. CTE (WITH) – Creates a temporary named result set to simplify complex queries.
2. JOIN – Combines related information from multiple tables.
3. LEFT JOIN – Includes all records from the left table, even when matching records do not exist in the right table.
4. GROUP BY – Groups records to perform calculations such as COUNT, SUM, and AVG.
5. HAVING – Filters grouped results after aggregation.
6. EXISTS / NOT EXISTS – Checks whether matching records exist or do not exist.
7. Self JOIN – Joins a table with itself, useful for finding mutual followers.
8. Window Function (NTILE) – Divides ordered records into approximately equal groups.

## Key Learning Outcomes

- Understanding relational database structures.
- Writing SQL queries for business analysis.
- Performing multi-table joins.
- Analyzing user engagement and social media activity.
- Using CTEs and window functions for advanced analysis.
- Extracting actionable insights from structured data.
| Table | Description |


## Author

**A V SAI SUBRAMANYAM**
