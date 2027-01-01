# Display all customer details who have made more than 5 payments.

SELECT * FROM sakila.customer
WHERE customer_id IN (
	  SELECT customer_id
      FROM sakila.payment
      GROUP BY customer_id
      HAVING COUNT(payment_id) > 5
      );
--------------------------------------------------------------------

# Find the names of actors who have acted in more than 10 films.

SELECT first_name, last_name
FROM sakila.actor
WHERE actor_id IN (
    SELECT actor_id
    FROM sakila.film_actor
    GROUP BY actor_id
    HAVING COUNT(film_id) > 10
);
------------------------------------------------------------------------------
  
# Find the names of customers who never made a payment.

SELECT first_name, last_name
FROM sakila.customer AS c
WHERE NOT EXISTS (
SELECT 1
FROM sakila.payment AS p
WHERE p.customer_id = c.customer_id
);
------------------------------------------------------------------

# List all films whose rental rate is higher than the average rental rate of all films.

SELECT title, rental_rate
FROM sakila.film
WHERE rental_rate > (
SELECT AVG(rental_rate)
FROM sakila.film
);
---------------------------------------------------------------------------------------

# List the titles of films that were never rented.

SELECT title
FROM sakila.film AS f
WHERE NOT EXISTS (
SELECT 1
FROM sakila.inventory AS i
WHERE i.film_id = f.film_id
AND EXISTS (
SELECT 1
FROM sakila.rental AS r
WHERE r.inventory_id = i.inventory_id
)
); 
---------------------------------------------------------------------------------

# Display the customers who rented films in the same month as customer with ID 5.

SELECT customer_id, first_name, last_name
FROM sakila.customer AS c
WHERE customer_id IN ( 
 SELECT customer_id
 FROM sakila.rental
 WHERE (YEAR(rental_date), MONTH(rental_date)) IN (
 SELECT YEAR(rental_date), MONTH(rental_date)
 FROM sakila.rental
 WHERE customer_id = 5
 )
) 
AND customer_id != 5;
------------------------------------------------------------------------------

# Find all staff members who handled a payment greater than the average payment amount.

SELECT staff_id, first_name, last_name
FROM sakila.staff
WHERE staff_id IN (
      SELECT staff_id
      FROM sakila.payment
      WHERE amount > (
		 SELECT AVG(amount)
         FROM sakila.payment
         )
		);
-----------------------------------------------------------------------------------

# Show the title and rental duration of films whose rental duration is greater than the average.

SELECT title, rental_duration
FROM sakila.film
WHERE rental_duration > (
    SELECT AVG(rental_duration)
    FROM sakila.film
); 
--------------------------------------------------------------------------

# Find all customers who have the same address as customer with ID 1.

SELECT * 
FROM sakila.customer
WHERE address_id = (
     SELECT address_id
     FROM sakila.customer
     WHERE customer_id = 1
)
AND customer_id != 1;
-----------------------------------------------------------------------

# List all payments that are greater than the average of all payments.

SELECT * 
FROM sakila.payment
WHERE amount > (
     SELECT AVG(amount)
     FROM sakila.payment
);
--------------------------------------------------------------------------
     




      