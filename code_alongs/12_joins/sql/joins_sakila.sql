-- 1. Vilka skådisar har spelat vilka filmer och vilka genrer?
SELECT 
    a.first_name,
    a.last_name,
    f.title,
    f.release_year,
    c.name
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id 
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
;

--- freq count
SELECT 
    c.name,
    COUNT(*) AS occurences
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id 
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name
ORDER BY occurences DESC
;


-- 2. Personalen 
-- a) vart bor dem? (address, stad och land)

SELECT
    s.first_name,
    s.last_name,
    s.address_id,
    ad.address,
    ci.city,
    ct.country
FROM staff s
LEFT JOIN address ad ON ad.address_id = s.address_id
LEFT JOIN city ci ON ci.city_id = ad.city_id
LEFT JOIN country ct ON ct.country_id = ci.country_id
;


-- b) vilken affär jobbar personalen på?

SELECT
    sf.first_name,
    sf.last_name,
    sr.store_id,
    ad.address,
    ci.city,
    ct.country
    
FROM staff sf
LEFT JOIN store sr ON sr.store_id = sf.store_id
LEFT JOIN address ad ON ad.address_id = sr.address_id
LEFT JOIN city ci ON ci.city_id = ad.city_id
LEFT JOIN country ct ON ct.country_id = ci.country_id
;

-- 3. Kunder som betalar mest

SELECT
    SUM(p.amount) as amount_sum,
    cu.first_name,
    cu.last_name,
    cu.active
FROM customer cu
LEFT JOIN payment p ON p.customer_id = cu.customer_id
GROUP BY cu.customer_id, cu.first_name, cu.last_name, cu.active
ORDER BY amount_sum DESC LIMIT 20;
;

-- 4. Vilka städer gillar vilka genrer?

SELECT
    ci.city,
    COUNT(cg.category_id) as cat_occurences,
    cg.name
FROM city ci
LEFT JOIN address ad ON ad.city_id = ci.city_id
LEFT JOIN customer cu ON cu.address_id = ad.address_id
LEFT JOIN rental rl ON rl.customer_id = cu.customer_id
LEFT JOIN inventory it ON it.inventory_id = rl.inventory_id
LEFT JOIN film f ON f.film_id = it.film_id
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category cg ON cg.category_id = fc.category_id
GROUP BY ci.city, cg.name
ORDER BY ci.city, cat_occurences DESC
;
