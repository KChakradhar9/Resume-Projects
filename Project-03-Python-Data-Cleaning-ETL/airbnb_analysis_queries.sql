
-- ============================================================
-- PROJECT 03: NYC AIRBNB DATA ANALYSIS
-- Database: airbnb_nyc_db
-- Table: listings
-- Purpose: Verify ETL data and perform exploratory SQL analysis
-- ============================================================


-- 1. Select the project database
USE airbnb_nyc_db;


-- ============================================================
-- SECTION 1: DATA VERIFICATION
-- ============================================================

-- 2. Check total number of records in the table
SELECT COUNT(*) AS total_listings
FROM listings;


-- 3. Check the number of unique listing IDs
-- Helps verify that listing IDs are not duplicated
SELECT COUNT(DISTINCT id) AS unique_listings
FROM listings;


-- 4. Preview the first 10 records
-- Useful for checking whether the data was loaded correctly
SELECT
    id,
    name,
    neighbourhood_cleansed,
    room_type,
    price
FROM listings
LIMIT 10;


-- ============================================================
-- SECTION 2: EXPLORATORY DATA ANALYSIS (EDA)
-- ============================================================

-- 5. Count listings by room type
-- Shows how listings are distributed across room categories
SELECT
    room_type,
    COUNT(*) AS total_listings
FROM listings
GROUP BY room_type
ORDER BY total_listings DESC;


-- 6. Calculate average price by room type
-- Excludes records where price is missing
SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price
FROM listings
WHERE price IS NOT NULL
GROUP BY room_type
ORDER BY average_price DESC;


-- 7. Find the top 10 neighbourhoods by listing count
-- Identifies neighbourhoods with the highest number of listings
SELECT
    neighbourhood_cleansed,
    COUNT(*) AS total_listings
FROM listings
GROUP BY neighbourhood_cleansed
ORDER BY total_listings DESC
LIMIT 10;


-- 8. Calculate average price by neighbourhood
-- COUNT(price) counts only listings with a non-NULL price
SELECT
    neighbourhood_cleansed,
    ROUND(AVG(price), 2) AS average_price,
    COUNT(price) AS listings_with_price
FROM listings
WHERE price IS NOT NULL
GROUP BY neighbourhood_cleansed
ORDER BY average_price DESC
LIMIT 10;


-- 9. Compare superhosts and non-superhosts
-- Compares listing count, average price and average rating
SELECT
    host_is_superhost,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(review_scores_rating), 2) AS average_rating
FROM listings
WHERE price IS NOT NULL
GROUP BY host_is_superhost;


-- 10. Calculate average availability by room type
-- Shows the average number of available days in a year
SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(availability_365), 2) AS average_available_days
FROM listings
GROUP BY room_type
ORDER BY average_available_days DESC;


-- 11. Average price and listing count by room type
-- Another view of room-type pricing and listing distribution
SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price
FROM listings
WHERE price IS NOT NULL
GROUP BY room_type
ORDER BY average_price DESC;


-- ============================================================
-- END OF PROJECT 03 SQL ANALYSIS
-- ============================================================
