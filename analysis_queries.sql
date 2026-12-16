
-- ============================================================
-- PROJECT: SOCIAL MEDIA ANALYTICS
-- DATABASE: Social_Media
-- SQL VERSION: MySQL 8.0+
-- ============================================================

USE Social_Media;

-- ============================================================
-- Q1. MOST ACTIVE USERS (POSTS + COMMENTS)
-- Find the top 10 users based on total posts and comments.
-- ============================================================

WITH post_counts AS (
    SELECT user_id, COUNT(*) AS total_posts
    FROM posts
    GROUP BY user_id
),
comment_counts AS (
    SELECT user_id, COUNT(*) AS total_comments
    FROM comments
    GROUP BY user_id
)
SELECT
    u.user_id,
    u.username,
    COALESCE(p.total_posts, 0) AS total_posts,
    COALESCE(c.total_comments, 0) AS total_comments,
    COALESCE(p.total_posts, 0) +
    COALESCE(c.total_comments, 0) AS total_activity
FROM users u
LEFT JOIN post_counts p ON u.user_id = p.user_id
LEFT JOIN comment_counts c ON u.user_id = c.user_id
ORDER BY total_activity DESC
LIMIT 10;


-- ============================================================
-- Q2. MOST LIKED POSTS AND CREATORS
-- Find the top 10 posts with the highest number of likes.
-- ============================================================

SELECT
    p.post_id,
    u.username,
    p.content,
    COUNT(l.like_id) AS total_likes
FROM posts p
JOIN users u
    ON p.user_id = u.user_id
LEFT JOIN likes l
    ON p.post_id = l.post_id
GROUP BY
    p.post_id, u.username, p.content
ORDER BY total_likes DESC
LIMIT 10;


-- ============================================================
-- Q3. TOP COUNTRIES BY AVERAGE ENGAGEMENT
-- Find countries with the highest average likes per post.
-- ============================================================

WITH post_likes AS (
    SELECT
        p.post_id,
        p.user_id,
        COUNT(l.like_id) AS total_likes
    FROM posts p
    LEFT JOIN likes l
        ON p.post_id = l.post_id
    GROUP BY p.post_id, p.user_id
)
SELECT
    u.country,
    ROUND(AVG(pl.total_likes), 2) AS avg_likes_per_post,
    COUNT(pl.post_id) AS total_posts
FROM post_likes pl
JOIN users u
    ON pl.user_id = u.user_id
GROUP BY u.country
ORDER BY avg_likes_per_post DESC;


-- ============================================================
-- Q4. TRENDING HASHTAGS
-- Find hashtags used in more than 20 posts.
-- ============================================================

SELECT
    h.hashtag_id,
    h.tag_name,
    h.category,
    COUNT(DISTINCT ph.post_id) AS total_posts
FROM hashtags h
JOIN post_hashtags ph
    ON h.hashtag_id = ph.hashtag_id
GROUP BY
    h.hashtag_id, h.tag_name, h.category
HAVING COUNT(DISTINCT ph.post_id) > 20
ORDER BY total_posts DESC;


-- ============================================================
-- Q5. TOP INFLUENCERS
-- Find users with the highest number of followers.
-- ============================================================

SELECT
    u.user_id,
    u.username,
    u.country,
    COUNT(f.follower_id) AS total_followers
FROM users u
LEFT JOIN followers f
    ON u.user_id = f.user_id
GROUP BY
    u.user_id, u.username, u.country
ORDER BY total_followers DESC
LIMIT 10;


-- ============================================================
-- Q6. FOLLOWERS WHO NEVER INTERACTED
-- Find users who follow others but never liked or commented.
--
-- Schema interpretation:
-- followers.user_id = account being followed
-- followers.follower_user_id = user who follows that account
-- ============================================================

SELECT DISTINCT
    u.user_id,
    u.username,
    u.country
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM followers f
    WHERE f.follower_user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM likes l
    WHERE l.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM comments c
    WHERE c.user_id = u.user_id
);


-- ============================================================
-- Q7. HASHTAGS WITH HIGHEST ENGAGEMENT
-- Calculate total likes + comments for each hashtag.
-- ============================================================

WITH post_engagement AS (
    SELECT
        p.post_id,
        COUNT(DISTINCT l.like_id) AS total_likes,
        COUNT(DISTINCT c.comment_id) AS total_comments
    FROM posts p
    LEFT JOIN likes l
        ON p.post_id = l.post_id
    LEFT JOIN comments c
        ON p.post_id = c.post_id
    GROUP BY p.post_id
)
SELECT
    h.hashtag_id,
    h.tag_name,
    SUM(pe.total_likes) AS total_likes,
    SUM(pe.total_comments) AS total_comments,
    SUM(pe.total_likes + pe.total_comments) AS total_engagement
FROM hashtags h
JOIN post_hashtags ph
    ON h.hashtag_id = ph.hashtag_id
JOIN post_engagement pe
    ON ph.post_id = pe.post_id
GROUP BY h.hashtag_id, h.tag_name
ORDER BY total_engagement DESC;


-- ============================================================
-- Q8. BUSIEST POSTING HOURS AND DAYS
-- ============================================================

-- Busiest posting hours

SELECT
    HOUR(created_at) AS posting_hour,
    COUNT(*) AS total_posts
FROM posts
GROUP BY HOUR(created_at)
ORDER BY total_posts DESC;


-- Busiest posting days

SELECT
    DAYNAME(created_at) AS posting_day,
    DAYOFWEEK(created_at) AS day_number,
    COUNT(*) AS total_posts
FROM posts
GROUP BY
    DAYNAME(created_at),
    DAYOFWEEK(created_at)
ORDER BY total_posts DESC;


-- ============================================================
-- Q9. INACTIVE USERS
-- Find users who have never posted, liked, or commented.
-- ============================================================

SELECT
    u.user_id,
    u.username,
    u.country,
    u.join_date
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM posts p
    WHERE p.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM likes l
    WHERE l.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM comments c
    WHERE c.user_id = u.user_id
);


-- ============================================================
-- Q10. TOP COUNTRIES WITH MOST INFLUENCERS
-- Definition: influencers are users in the top 10% by follower
-- count, using NTILE(10).
-- ============================================================

WITH user_followers AS (
    SELECT
        u.user_id,
        u.username,
        u.country,
        COUNT(f.follower_id) AS total_followers
    FROM users u
    LEFT JOIN followers f
        ON u.user_id = f.user_id
    GROUP BY
        u.user_id, u.username, u.country
),
ranked_users AS (
    SELECT
        *,
        NTILE(10) OVER (
            ORDER BY total_followers DESC
        ) AS influencer_group
    FROM user_followers
)
SELECT
    country,
    COUNT(*) AS total_influencers,
    ROUND(AVG(total_followers), 2) AS avg_followers
FROM ranked_users
WHERE influencer_group = 1
GROUP BY country
ORDER BY total_influencers DESC;


-- ============================================================
-- BONUS 1. ENGAGEMENT PER POST
-- Total likes + comments divided by total posts.
-- This is average interactions per post, not a reach-based
-- engagement rate.
-- ============================================================

WITH user_activity AS (
    SELECT
        u.user_id,
        u.username,
        COUNT(DISTINCT p.post_id) AS total_posts,
        COUNT(DISTINCT l.like_id) AS total_likes,
        COUNT(DISTINCT c.comment_id) AS total_comments
    FROM users u
    LEFT JOIN posts p
        ON u.user_id = p.user_id
    LEFT JOIN likes l
        ON p.post_id = l.post_id
    LEFT JOIN comments c
        ON p.post_id = c.post_id
    GROUP BY u.user_id, u.username
)
SELECT
    user_id,
    username,
    total_posts,
    total_likes,
    total_comments,
    ROUND(
        (total_likes + total_comments) /
        NULLIF(total_posts, 0), 2
    ) AS interactions_per_post
FROM user_activity
ORDER BY interactions_per_post DESC;


-- ============================================================
-- BONUS 2. MUTUAL FOLLOWERS
-- Find pairs of users who follow each other.
-- ============================================================

SELECT
    u1.username AS user_one,
    u2.username AS user_two
FROM followers f1
JOIN followers f2
    ON f1.user_id = f2.follower_user_id
   AND f1.follower_user_id = f2.user_id
JOIN users u1
    ON f1.follower_user_id = u1.user_id
JOIN users u2
    ON f1.user_id = u2.user_id
WHERE f1.follower_user_id < f1.user_id;


-- ============================================================
-- BONUS 3. MOST USED HASHTAGS BY TOP 5 INFLUENCERS
-- ============================================================

WITH user_followers AS (
    SELECT
        u.user_id,
        u.username,
        COUNT(f.follower_id) AS total_followers
    FROM users u
    LEFT JOIN followers f
        ON u.user_id = f.user_id
    GROUP BY u.user_id, u.username
),
top_influencers AS (
    SELECT user_id, username
    FROM user_followers
    ORDER BY total_followers DESC
    LIMIT 5
)
SELECT
    ti.username,
    h.tag_name,
    COUNT(DISTINCT ph.post_id) AS hashtag_usage
FROM top_influencers ti
JOIN posts p
    ON ti.user_id = p.user_id
JOIN post_hashtags ph
    ON p.post_id = ph.post_id
JOIN hashtags h
    ON ph.hashtag_id = h.hashtag_id
GROUP BY ti.username, h.tag_name
ORDER BY ti.username, hashtag_usage DESC;


-- ============================================================
-- BONUS 4. COUNTRY-WISE ENGAGEMENT LEADERBOARD
-- ============================================================

WITH user_activity AS (
    SELECT
        u.user_id,
        u.country,
        COUNT(DISTINCT p.post_id) AS total_posts,
        COUNT(DISTINCT l.like_id) AS total_likes,
        COUNT(DISTINCT c.comment_id) AS total_comments
    FROM users u
    LEFT JOIN posts p
        ON u.user_id = p.user_id
    LEFT JOIN likes l
        ON p.post_id = l.post_id
    LEFT JOIN comments c
        ON p.post_id = c.post_id
    GROUP BY u.user_id, u.country
)
SELECT
    country,
    SUM(total_posts) AS total_posts,
    SUM(total_likes) AS total_likes,
    SUM(total_comments) AS total_comments,
    SUM(total_likes + total_comments) AS total_engagement
FROM user_activity
GROUP BY country
ORDER BY total_engagement DESC;
