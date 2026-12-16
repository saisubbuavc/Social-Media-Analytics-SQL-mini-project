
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


## SQL Logic Used for Each Business Question

| No. | Business Question | SQL Logic / Approach |
|---|---|---|
| 1 | Most Active Users | Used CTEs to separately calculate each user's post count and comment count. Combined both counts using `COALESCE()` and sorted by total activity in descending order. |
| 2 | Most Liked Posts and Creators | Joined `posts`, `users`, and `likes` tables. Used `COUNT()` to calculate likes for each post and `ORDER BY` to identify the top 10 posts. |
| 3 | Top Countries by Average Engagement | Used a CTE to calculate likes per post. Joined the result with the `users` table, grouped by country, and calculated average likes using `AVG()`. |
| 4 | Trending Hashtags | Joined `hashtags` and `post_hashtags`. Used `COUNT(DISTINCT post_id)` to count how many posts contain each hashtag and `HAVING` to filter hashtags used in more than 20 posts. |
| 5 | Top Influencers | Used a `LEFT JOIN` between `users` and `followers`. Applied `COUNT()` to calculate followers for each user and sorted the results in descending order. |
| 6 | Followers Who Never Interacted | Used `EXISTS` to identify users who follow other accounts and `NOT EXISTS` to exclude users who have liked or commented on posts. |
| 7 | Hashtags with Highest Engagement | Used a CTE to calculate likes and comments for each post. Joined it with hashtag mapping tables and calculated total engagement using `SUM()`. |
| 8 | Busiest Posting Hours or Days | Used MySQL date and time functions such as `HOUR()`, `DAYNAME()`, and `DAYOFWEEK()` to group posts by hour and weekday. |
| 9 | Inactive Users | Used multiple `NOT EXISTS` subqueries to identify users who have never created posts, liked posts, or commented. |
| 10 | Top Countries with Most Influencers | Used a CTE to calculate follower counts, applied the `NTILE(10)` window function to divide users into ten groups, and counted top-group influencers country-wise. |

## Bonus Questions – SQL Logic

| No. | Bonus Analysis | SQL Logic / Approach |
|---|---|---|
| 1 | Engagement per Post | Used joins and aggregate functions to calculate total likes and comments for each user. Divided total interactions by the number of posts using `NULLIF()` to avoid division by zero. |
| 2 | Mutual Followers | Used a self-join on the `followers` table to identify pairs of users who follow each other. |
| 3 | Most Used Hashtags by Top 5 Influencers | Used a CTE to identify the top five users by follower count. Joined their posts with hashtag mapping tables and counted hashtag usage. |
| 4 | Country-wise Engagement Leaderboard | Calculated posts, likes, and comments for each user, then grouped the results by country to calculate total engagement. |

## Important SQL Concepts Applied

| SQL Concept | Purpose in This Project |
|---|---|
| JOIN | Combines data from multiple related tables. |
| LEFT JOIN | Includes users or posts even when matching records do not exist. |
| SELF JOIN | Identifies mutual follower relationships. |
| GROUP BY | Groups records for aggregate calculations. |
| HAVING | Filters grouped results based on aggregate conditions. |
| CTE | Organizes complex queries into smaller, readable steps. |
| EXISTS / NOT EXISTS | Checks whether related records exist or do not exist. |
| COALESCE | Replaces NULL values with default values such as zero. |
| NULLIF | Prevents division-by-zero errors. |
| Window Functions | Ranks or divides records without losing individual rows. |
| Date Functions | Extracts hours and weekdays from timestamps. |
| Aggregate Functions | Calculates counts, sums, and averages. |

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


## Author

**A V SAI SUBRAMANYAM**
