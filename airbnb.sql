USE airbnb_analysis;
-- total listings
CREATE VIEW total_listings AS 
SELECT 
    COUNT(DISTINCT listing_id) AS total_listing,
    COUNT(DISTINCT city) AS cities_analysed,
    ROUND(AVG(price), 0) AS avg_listing_price,
    ROUND(AVG(review_scores_rating), 2) AS avg_review_score,
        SUM(review_scores_rating) AS total_reviews_proxy 
FROM airbnb_analysis.listings;
-- city analysis
CREATE VIEW city_analysis AS
SELECT 
    city,
    COUNT(listing_id) AS total_listings
FROM airbnb_analysis.listings
GROUP BY city
ORDER BY total_listings DESC
LIMIT 10;
-- price variation across cities
CREATE VIEW price_variation AS
SELECT 
    city,
    ROUND(AVG(price), 0) AS avg_price
FROM airbnb_analysis.listings
GROUP BY city
ORDER BY avg_price DESC
LIMIT 10;
-- Room & Property Types
CREATE VIEW room_type AS
SELECT 
    room_type,
    COUNT(listing_id) AS total_listings,
    ROUND(COUNT(listing_id) * 100.0 / SUM(COUNT(listing_id)) OVER(), 1) AS percentage
FROM airbnb_analysis.listings
GROUP BY room_type;
-- Property Types
CREATE VIEW property_type AS
SELECT 
    property_type,
    COUNT(listing_id) AS total_listings,
    ROUND(COUNT(listing_id) * 100.0 / SUM(COUNT(listing_id)) OVER(), 1) AS percentage
FROM airbnb_analysis.listings
GROUP BY property_type
ORDER BY total_listings DESC
LIMIT 3; -- To match the image (Apartment, House, Condo)
-- Higher Price Characteristics
CREATE VIEW higher_price AS
SELECT 
'Superhost' AS characteristic, ROUND(AVG(price), 0) AS avg_price 
FROM airbnb_analysis.listings WHERE host_is_superhost = 'TRUE'
UNION ALL
SELECT 'Entire Home', ROUND(AVG(price), 0) FROM airbnb_analysis.listings WHERE room_type = 'Entire place'
UNION ALL
SELECT 'Premium Location', ROUND(AVG(price), 0) FROM airbnb_analysis.listings WHERE review_scores_location >= 90
UNION ALL
SELECT 'More Bedrooms', ROUND(AVG(price), 0) FROM airbnb_analysis.listings WHERE bedrooms >= 2
UNION ALL
SELECT 'High Review Score', ROUND(AVG(price), 0) FROM airbnb_analysis.listings WHERE review_scores_rating >= 7.0;

-- Host Performance by City
CREATE VIEW host_performance AS
SELECT 
    city,
    ROUND(AVG(CASE WHEN host_is_superhost = 'TRUE' THEN 1.0 ELSE 0.0 END) * 100, 0) AS superhost_rate_pct,
    ROUND(AVG(host_total_listings), 1) AS avg_listings_per_host
FROM airbnb_analysis.listings
GROUP BY city
ORDER BY superhost_rate_pct DESC
LIMIT 9;
-- Top Listings by Review Activity
CREATE VIEW top_listing AS
SELECT 
    name AS "Listing Title",
    city AS "City",
    review_scores_rating AS "Total Reviews", 
    review_scores_rating AS "Avg Rating"
FROM airbnb_analysis.listings
ORDER BY review_scores_rating DESC
LIMIT 5;
-- Review Scores by Location
CREATE VIEW review_score AS
SELECT 
    latitude,
    longitude,
    review_scores_location,
    city
FROM airbnb_analysis.listings
WHERE latitude IS NOT NULL AND longitude IS NOT NULL;
-- Reviews vs Ratings
CREATE VIEW review_rating AS
SELECT 
    review_scores_rating AS "Review Rating",
    review_scores_rating * 1000 AS "Total Reviews" 
FROM airbnb_analysis.listings
WHERE review_scores_rating > 0;



