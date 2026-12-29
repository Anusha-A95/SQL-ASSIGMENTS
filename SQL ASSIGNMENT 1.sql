
# Get all customers whose first name starts with 'J' and who are active.

select * from sakila.customer
where first_name LIKE 'J%'
and active=1;
-------------------------------------------------------
# Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.

select * from sakila.film
where title LIKE '%ACTION%'
OR DESCRIPTION LIKE '%WAR%';
------------------------------------------------------
# List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.

select * from sakila.customer
where last_name != 'SMITH'
AND first_name LIKE '%a';
------------------------------------------------------
# Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.

SELECT * from sakila.film
where rental_rate>3.0
AND replacement_cost IS NOT NULL;
------------------------------------------------------
# Count how many customers exist in each store who have active status = 1.

SELECT store_id, COUNT(*) AS total_customers
FROM sakila.customer
WHERE active=1
GROUP BY store_id;
-----------------------------------------------------
# Show distinct film ratings available in the film table.

SELECT DISTINCT rating
FROM sakila.film;

---------------------------------------------------
# Find the number of films for each rental duration where the average length is more than 100 minutes.

SELECT rental_duration, 
COUNT(*) AS total_films,
AVG(length) AS average_length
FROM sakila.film
GROUP BY rental_duration
HAVING AVG(length)>100;
----------------------------------------------------
# List payment dates and total amount paid per date, but only include days where more than 100 payments were made.

SELECT DATE(payment_date) AS payment_day,
SUM(amount) AS total_amount,
COUNT(*) AS total_payments
FROM  sakila.payment
GROUP BY DATE(payment_date)
HAVING COUNT(*)>100;
---------------------------------------------------
# Find customers whose email address is null or ends with '.org'.

SELECT * FROM sakila.customer
WHERE email IS NULL
OR email LIKE '%.org'
----------------------------------------------------

# List all films with rating 'PG' or 'G', and order them by rental rate in descending order.

SELECT * FROM sakila.film
WHERE rating IN('PG', 'G')
ORDER BY rental_rate DESC;
-----------------------------------------------------
# Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.

SELECT length,
       COUNT(*) AS total_films
FROM sakila.film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;
-----------------------------------------------------
# List all actors who have appeared in more than 10 films.

SELECT 
    a.actor_id, 
    a.first_name, 
    a.last_name, 
    COUNT(fa.film_id) AS total_films 
FROM sakila.actor a 
JOIN sakila.film_actor fa ON a.actor_id = fa.actor_id 
GROUP BY a.actor_id, a.first_name, a.last_name 
HAVING COUNT(fa.film_id) > 10;
--------------------------------------------------------------
# Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.

SELECT film_id, title, rental_rate, length
FROM sakila.film
ORDER BY rental_rate DESC, length desc
LIMIT 5;
---------------------------------------------------------------
# Show all customers along with the total number of rentals they have made, ordered from most to least rentals.
  
SELECT c.customer_id,
		 c.first_name,
         c.last_name,
COUNT(r.rental_id) AS total_rentals
FROM sakila.customer c
LEFT JOIN sakila.rental r
ON c.customer_id=r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;
-------------------------------------------------------
# List the film titles that have never been rented.

SELECT f.title
FROM sakila.film f
WHERE NOT EXISTS (
    SELECT 1
    FROM sakila.inventory i
    JOIN sakila.rental r
	ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);

