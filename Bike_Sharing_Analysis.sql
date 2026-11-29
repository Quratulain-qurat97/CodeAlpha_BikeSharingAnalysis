
-- =====================================================
-- BIKE SHARING DATA ANALYSIS
-- Database: bike_sharing_analysis
-- Dataset: UCI Bike Sharing Dataset (day.csv)
-- =====================================================

-- 1. DATABASE SETUP
CREATE DATABASE IF NOT EXISTS bike_sharing_analysis;

USE bike_sharing_analysis;


-- 2. INITIAL DATA EXPLORATION

-- View all records
SELECT *
FROM bike_sharing_analysis.day;

-- Count total records
SELECT COUNT(*) AS total_records
FROM bike_sharing_analysis.day;

-- Preview first 10 records
SELECT *
FROM bike_sharing_analysis.day
LIMIT 10;




-- Check missing values in important columns
SELECT
COUNT(*) AS total_records,
SUM(dteday IS NULL) AS missing_dates,
SUM(weathersit IS NULL) AS missing_weather,
SUM(temp IS NULL) AS missing_temperature,
SUM(casual IS NULL) AS missing_casual,
SUM(registered IS NULL) AS missing_registered,
SUM(cnt IS NULL) AS missing_total_rentals
FROM bike_sharing_analysis.day;


-- Check duplicate dates
SELECT
dteday,
COUNT(*) AS duplicate_count
FROM bike_sharing_analysis.day
GROUP BY dteday
HAVING COUNT(*) > 1;


-- Verify total rentals
SELECT
COUNT(*) AS total_records,
SUM(cnt) AS total_rentals,
SUM(casual) AS total_casual_rentals,
SUM(registered) AS total_registered_rentals,
SUM(cnt) - SUM(casual) - SUM(registered) AS rental_difference
FROM bike_sharing_analysis.day;




-- =====================================================
-- BUSINESS QUESTIONS AND SQL ANALYSIS
-- =====================================================


-- 1. Which year had the highest and lowest rental demand?

SELECT
YEAR(dteday) AS rental_year,
SUM(cnt) AS total_rentals
FROM bike_sharing_analysis.day
GROUP BY YEAR(dteday)
ORDER BY total_rentals DESC;


-- 2. Which month had the highest and lowest average rentals?

SELECT
MONTH(dteday) AS month_number,
MONTHNAME(dteday) AS rental_month,
ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY
MONTH(dteday),
MONTHNAME(dteday)
ORDER BY month_number;


-- 3. How does rental demand change across temperature ranges?

-- Temperature thresholds are custom categories based on
-- the normalized temp values in the dataset.

SELECT
CASE
WHEN temp < 0.25 THEN 'Cold'
WHEN temp < 0.50 THEN 'Mild'
WHEN temp < 0.75 THEN 'Warm'
ELSE 'Hot'
END AS temperature_range,
ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY temperature_range
ORDER BY average_daily_rentals ASC;


-- 4. How do weather conditions relate to daily rental demand?

SELECT
CASE
WHEN weathersit = 1 THEN 'Clear or Partly Cloudy'
WHEN weathersit = 2 THEN 'Misty or Cloudy'
WHEN weathersit = 3 THEN 'Light Rain or Snow'
WHEN weathersit = 4 THEN 'Heavy Rain or Snow'
ELSE 'Unknown'
END AS weather_condition,
ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY weather_condition
ORDER BY average_daily_rentals ASC;


-- 5. Do casual and registered users respond differently to weather?

SELECT
CASE
WHEN weathersit = 1 THEN 'Clear or Partly Cloudy'
WHEN weathersit = 2 THEN 'Misty or Cloudy'
WHEN weathersit = 3 THEN 'Light Rain or Snow'
WHEN weathersit = 4 THEN 'Heavy Rain or Snow'
ELSE 'Unknown'
END AS weather_condition,
ROUND(AVG(casual), 2) AS average_casual_rentals,
ROUND(AVG(registered), 2) AS average_registered_rentals
FROM bike_sharing_analysis.day
GROUP BY weather_condition
ORDER BY weather_condition;


-- 6. Which weekdays have the highest and lowest average bike rentals?

SELECT
CASE
WHEN weekday = 0 THEN 'Sunday'
WHEN weekday = 1 THEN 'Monday'
WHEN weekday = 2 THEN 'Tuesday'
WHEN weekday = 3 THEN 'Wednesday'
WHEN weekday = 4 THEN 'Thursday'
WHEN weekday = 5 THEN 'Friday'
WHEN weekday = 6 THEN 'Saturday'
ELSE 'Unknown'
END AS weekday_name,
ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY weekday_name
ORDER BY average_daily_rentals ASC;
