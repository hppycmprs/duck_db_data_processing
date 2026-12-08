DESC;

FROM
    actor
LIMIT
    5;

-- bridge table or junction table
FROM
    film_actor
LIMIT
    5;

FROM
    film
LIMIT
    2;

FROM
    film_category
LIMIT
    2;

FROM
    category
LIMIT
    6;

-- 16
SELECT
    COUNT(*)
FROM
    category;

-- 1000 films
SELECT
    COUNT(*),
    COUNT(DISTINCT title)
FROM
    film;

DESC TABLE film;


SELECT
    first_name,
    last_name
FROM customer  
WHERE first_name ILIKE 'd%' AND last_name ILIKE '%t';


-- MORE EDAs 
-- uppgift gör mer EDA 
-- 1. Hur många customers finns det? Lista några customers
SELECT COUNT(customer_id) FROM customer;
SELECT first_name, last_name FROM customer WHERE first_name ILIKE 'f%';

-- 2. Hur många staff finns? Lista alla staffs
SELECT DISTINCT staff_id FROM staff;
SELECT first_name, last_name FROM staff;

-- 3. Hur många affärer finns? Lista alla affärer
SELECT DISTINCT store_id FROM store;
SELECT * FROM store;

-- 4. Kika på barnfilmer som är billiga att hyra
SELECT DISTINCT rating FROM film;
SELECT DISTINCT rental_rate FROM film;
SELECT * FROM film WHERE rating = 'G' AND rental_rate = 0.99;

-- 5. Hitta längsta filmer och kortaste filmer
SELECT MAX(length), MIN(length) FROM film;

-- 6. Statistik på rental_rate -> minsta, medel, median, max
SELECT MIN(rental_rate) AS cheapest, ROUND(AVG(rental_rate), 2) AS average, MEDIAN(rental_rate) AS median, MAX(rental_rate) AS expensivenest_haha FROM film;

-- gör mer EDA själv
-- Hur många filmer finns det för varje unik speltid?
SELECT length, COUNT(*) as no_of_films FROM film GROUP BY length ORDER BY no_of_films DESC;