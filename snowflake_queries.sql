USE DATABASE HOTEL_PROJECT;
USE SCHEMA ANALYTICS;

SELECT COUNT(*)
FROM HOTEL_BOOKINGS;

DESC TABLE HOTEL_BOOKINGS;

ALTER TABLE HOTEL_BOOKINGS
ADD COLUMN total_nights INT;

UPDATE HOTEL_BOOKINGS
SET total_nights =
stays_in_week_nights +
stays_in_weekend_nights;

SELECT
hotel,
COUNT(*) AS total_bookings,
SUM(is_canceled) AS cancellations,
ROUND(SUM(is_canceled)/COUNT(*)*100,2) AS cancellation_rate
FROM HOTEL_BOOKINGS
GROUP BY hotel;

SELECT
arrival_date_year,
arrival_date_month,
COUNT(*) AS bookings
FROM HOTEL_BOOKINGS
GROUP BY arrival_date_year, arrival_date_month
ORDER BY arrival_date_year;

SELECT
hotel,
SUM(adr * total_nights) AS estimated_revenue
FROM HOTEL_BOOKINGS
GROUP BY hotel;

SELECT
country,
COUNT(*) AS bookings
FROM HOTEL_BOOKINGS
GROUP BY country
ORDER BY bookings DESC
LIMIT 10;

SELECT
market_segment,
COUNT(*) AS bookings
FROM HOTEL_BOOKINGS
GROUP BY market_segment
ORDER BY bookings DESC;

SELECT
customer_type,
COUNT(*) AS total_customers
FROM HOTEL_BOOKINGS
GROUP BY customer_type;

CREATE VIEW booking_summary AS
SELECT
hotel,
COUNT(*) AS bookings,
SUM(is_canceled) AS cancellations
FROM HOTEL_BOOKINGS
GROUP BY hotel;

SELECT hotel, COUNT(*) AS total_bookings
FROM HOTEL_PROJECT.ANALYTICS.HOTEL_BOOKINGS
GROUP BY hotel;