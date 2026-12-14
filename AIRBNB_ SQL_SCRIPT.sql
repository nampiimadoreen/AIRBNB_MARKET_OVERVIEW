-- AIRBNB MARKET PERFORMANCE ASSIGNMENT 
-- ANALYSTLAB AFRICA 
-- ...............................................

-- CREATING DATABASE
CREATE DATABASE IF NOT EXISTS airbnb_track_a;
USE airbnb_track_a;

-- IMPORTING LISTINGS TABLE


CREATE TABLE listings_raw (
    listing_id VARCHAR(50),
    name TEXT,
    host_id VARCHAR(50),
    host_since VARCHAR(50),
    host_location TEXT,
    host_response_time VARCHAR(100),
    host_response_rate VARCHAR(50),
    host_acceptance_rate VARCHAR(50),
    host_is_superhost VARCHAR(10),
    host_total_listings_count VARCHAR(50),
    host_has_profile_pic VARCHAR(10),
    host_identity_verified VARCHAR(10),
    neighbourhood TEXT,
    district TEXT,
    city VARCHAR(100),
    latitude VARCHAR(50),
    longitude VARCHAR(50),
    property_type TEXT,
    room_type VARCHAR(100),
    accommodates VARCHAR(50),
    bedrooms VARCHAR(50),
    amenities LONGTEXT,
    price VARCHAR(50),
    minimum_nights VARCHAR(50),
    maximum_nights VARCHAR(50),
    review_scores_rating VARCHAR(50),
    review_scores_accuracy VARCHAR(50),
    review_scores_cleanliness VARCHAR(50),
    review_scores_checkin VARCHAR(50),
    review_scores_communication VARCHAR(50),
    review_scores_location VARCHAR(50),
    review_scores_value VARCHAR(50),
    instant_bookable VARCHAR(10)
);

DESCRIBE listings_raw;

SHOW VARIABLES LIKE 'local_infile';
-- Enable local CSV file importing on the MySQL server

SET GLOBAL local_infile = 1;

-- Verify that local file importing is enabled
SHOW VARIABLES LIKE 'local_infile'; 

--  Confirm the currently selected database
SELECT DATABASE();
SHOW TABLES FROM airbnb_track_a;
-- importing listings table 

SELECT COUNT(*) AS total_records
FROM listings_raw;

LOAD DATA LOCAL INFILE
'C:/Users/nampi/OneDrive/Desktop/AalyticsLab-Africa AIRbnb_week 1/RAW DATA/Listings.csv'

INTO TABLE listings_raw

CHARACTER SET latin1

FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'


LINES TERMINATED BY '\r\n'

IGNORE 1 ROWS;

-- confirms the number of rows loaded into our table.
SELECT COUNT(*) AS total_listings
FROM listings_raw;

-- inspect the imported values and column alignment.

SELECT *
FROM listings_raw
LIMIT 5;

-- Checking for duplicate listing IDs


SELECT
    listing_id,
    COUNT(*) AS occurrences
FROM listings_raw
GROUP BY listing_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

-- checking for missing values
SELECT
    COUNT(*) AS total_records,

    SUM(city IS NULL OR city = '') AS missing_city,

    SUM(price IS NULL OR price = '') AS missing_price,

    SUM(bedrooms IS NULL OR bedrooms = '') AS missing_bedrooms,

    SUM(district IS NULL OR district = '') AS missing_district,

    SUM(host_response_rate IS NULL OR host_response_rate = '') AS missing_response_rate,

    SUM(host_acceptance_rate IS NULL OR host_acceptance_rate = '') AS missing_acceptance_rate

FROM listings_raw; 

-- heck for zero, negative and non-numeric prices.

SELECT
    COUNT(*) AS total_records,

    SUM(CAST(price AS DECIMAL(12,2)) = 0)
        AS zero_prices,

    SUM(CAST(price AS DECIMAL(12,2)) < 0)
        AS negative_prices,

    SUM(price IS NULL OR price = '')
        AS missing_prices

FROM listings_raw;
-- checking where the zeros belong
SELECT
    city,
    COUNT(*) AS zero_price_listings
FROM listings_raw
WHERE CAST(price AS DECIMAL(12,2)) = 0
GROUP BY city
ORDER BY zero_price_listings DESC;
--
SELECT
    MIN(CAST(price AS DECIMAL(12,2))) AS minimum_price,
    MAX(CAST(price AS DECIMAL(12,2))) AS maximum_price,
    ROUND(AVG(CAST(price AS DECIMAL(12,2))), 2) AS average_price

WHERE CAST(price AS DECIMAL(12,2)) > 0

GROUP BY city

ORDER BY city;
-- creating and loading reviews tableUSE airbnb_track_a;

CREATE TABLE reviews_raw (
    listing_id VARCHAR(50),
    review_id VARCHAR(50),
    date VARCHAR(50),
    reviewer_id VARCHAR(50)
);
LOAD DATA LOCAL INFILE
'C:/Users/nampi/OneDrive/Desktop/AalyticsLab-Africa AIRbnb_week 1/RAW DATA/Reviews.csv'

INTO TABLE reviews_raw

CHARACTER SET latin1

FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'

LINES TERMINATED BY '\r\n'

IGNORE 1 ROWS;

   
SELECT
    COUNT(*) AS total_review_records
FROM reviews_raw;

-- We are checking whether review_id appears more than once.

SELECT
    COUNT(*) AS duplicated_review_ids
FROM (
    SELECT review_id
    FROM reviews_raw
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS duplicates;

CREATE INDEX idx_reviews_listing_id
ON reviews_raw (listing_id);
SELECT 1 AS connection_test;
CREATE INDEX idx_reviews_listing_id
ON reviews_raw (listing_id);
SHOW INDEX FROM reviews_raw;
CREATE INDEX idx_listings_listing_id
ON listings_raw (listing_id);
-- JOINING THE TWO TABLES
SELECT COUNT(*) AS unmatched_review_records

FROM reviews_raw r

LEFT JOIN listings_raw l
    ON r.listing_id = l.listing_id

WHERE l.listing_id IS NULL;

-- Which cities have the highest number of Airbnb listings?

SELECT
    city,
    COUNT(*) AS total_listings

FROM listings_raw

GROUP BY city

ORDER BY total_listings DESC;

-- QUESTION 2: Distribution of Airbnb listings across room types

SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM listings_raw),
        2
    ) AS percentage_of_listings
FROM listings_raw
GROUP BY room_type
ORDER BY total_listings DESC;
-- QUESTION 3: Identify the most common Airbnb property types

SELECT
    property_type,
    COUNT(*) AS total_listings,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM listings_raw),
        2
    ) AS percentage_of_listings
FROM listings_raw
GROUP BY property_type
ORDER BY total_listings DESC;

-- QUESTION 4: Compare advertised prices within each city
-- Exclude zero prices from the price statistics.

SELECT
    city,
    COUNT(*) AS listings_with_valid_prices,
    ROUND(MIN(CAST(price AS DECIMAL(12,2))), 2) AS minimum_price,
    ROUND(AVG(CAST(price AS DECIMAL(12,2))), 2) AS average_price,
    ROUND(MAX(CAST(price AS DECIMAL(12,2))), 2) AS maximum_price
FROM listings_raw
WHERE price IS NOT NULL
  AND TRIM(price) <> ''
  AND CAST(price AS DECIMAL(12,2)) > 0
GROUP BY city
ORDER BY average_price DESC;
-- QUESTION 5: Find neighbourhoods with the largest
-- concentrations of Airbnb listings in each city.

SELECT
    city,
    neighbourhood,
    COUNT(*) AS total_listings
FROM listings_raw
WHERE neighbourhood IS NOT NULL
  AND TRIM(neighbourhood) <> ''
GROUP BY city, neighbourhood
ORDER BY total_listings DESC
LIMIT 20;

-- 6. Find listings with the highest review scores.
-- Show listings with a perfect overall rating of 100.

SELECT
    listing_id,
    name,
    city,
    property_type,
    review_scores_rating
FROM listings_raw
WHERE review_scores_rating IS NOT NULL
  AND TRIM(review_scores_rating) <> ''
  AND CAST(review_scores_rating AS DECIMAL(5,2)) = 100
ORDER BY city, listing_id
LIMIT 20;

-- QUESTION 6: Identify listings with the highest available review scores.


SELECT
    listing_id,
    name,
    city,
    property_type,
    CAST(review_scores_rating AS DECIMAL(5,2)) AS review_rating
FROM listings_raw
WHERE review_scores_rating IS NOT NULL
  AND TRIM(review_scores_rating) <> ''
ORDER BY review_rating DESC, city
LIMIT 20;

-- QUESTION 7: Counting the number of reviews recorded for each listing.

SELECT
    listing_id,
    COUNT(*) AS total_reviews
FROM reviews_raw
GROUP BY listing_id
ORDER BY total_reviews DESC;

-- QUESTION 8: Analyse Airbnb review activity over time.

SELECT
    YEAR(STR_TO_DATE(`date`, '%Y-%m-%d')) AS review_year,
    MONTH(STR_TO_DATE(`date`, '%Y-%m-%d')) AS review_month,
    COUNT(*) AS total_reviews
FROM reviews_raw
WHERE STR_TO_DATE(`date`, '%Y-%m-%d') IS NOT NULL
GROUP BY
    YEAR(STR_TO_DATE(`date`, '%Y-%m-%d')),
    MONTH(STR_TO_DATE(`date`, '%Y-%m-%d'))
ORDER BY review_year, review_month;

-- QUESTION 9: Compare host response and acceptance rates across cities.

SELECT
    city,
    COUNT(*) AS total_listings,

    COUNT(host_response_rate) AS listings_with_response_rate,
    ROUND(
        AVG(
            CAST(
                NULLIF(REPLACE(host_response_rate, '%', ''), '')
                AS DECIMAL(5,2)
            )
        ), 2
    ) AS average_response_rate,

    COUNT(host_acceptance_rate) AS listings_with_acceptance_rate,
    ROUND(
        AVG(
            CAST(
                NULLIF(REPLACE(host_acceptance_rate, '%', ''), '')
                AS DECIMAL(5,2)
            )
        ), 2
    ) AS average_acceptance_rate

FROM listings_raw
GROUP BY city
ORDER BY average_response_rate DESC;

-- 10. with higher advertised prices in each city.

SELECT
    city,
    room_type,
    property_type,
    accommodates,
    COUNT(*) AS total_listings,
    ROUND(AVG(CAST(price AS DECIMAL(12,2))), 2) AS average_price
FROM listings_raw
WHERE price IS NOT NULL
  AND TRIM(price) <> ''
  AND CAST(price AS DECIMAL(12,2)) > 0
GROUP BY
    city,
    room_type,
    property_type,
    accommodates
ORDER BY
    city,
    average_price DESC;