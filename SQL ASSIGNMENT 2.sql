
# Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates

SELECT first_name,
       last_name,
       email,
       address_id,
       store_id,
       active,
COUNT(*) AS duplicate_count
FROM sakila.customer
GROUP BY first_name,
         last_name,
         email,
         address_id,
         store_id,
         active
HAVING COUNT(*)>1;
---------------------------------------------------------------------
#Number of times letter 'a' is repeated in film descriptions

SELECT SUM(
       CHAR_LENGTH(LOWER(description))
       - CHAR_LENGTH(REPLACE(LOWER(description),'a',''))
) AS total_a_count
FROM sakila.film;
---------------------------------------------------------------------
# Number of times each vowel is repeated in film descriptions 

SELECT 'a' AS vowel,
       SUM(CHAR_LENGTH(LOWER(f.description))
       - CHAR_LENGTH(REPLACE(LOWER(f.description), 'a', ''))) AS total_count
FROM sakila.film AS f

UNION ALL

SELECT 'e',
       SUM(CHAR_LENGTH(LOWER(f.description))
       - CHAR_LENGTH(REPLACE(LOWER(f.description), 'e', '')))
FROM sakila.film AS f

UNION ALL

SELECT 'i',
       SUM(CHAR_LENGTH(LOWER(f.description))
       - CHAR_LENGTH(REPLACE(LOWER(f.description), 'i', '')))
FROM sakila.film AS f

UNION ALL

SELECT 'o',
       SUM(CHAR_LENGTH(LOWER(f.description))
       - CHAR_LENGTH(REPLACE(LOWER(f.description), 'o', '')))
FROM sakila.film AS f

UNION ALL

SELECT 'u',
       SUM(CHAR_LENGTH(LOWER(f.description))
       - CHAR_LENGTH(REPLACE(LOWER(f.description), 'u', '')))
FROM sakila.film AS f;
--------------------------------------------------------------------------
# Display the payments made by each customer
        # 1. Month wise
        # 2. Year wise
        # 3. Week wise
 
 #4.1 Month wise payments
 
SELECT customer_id,
       YEAR(payment_date) AS payment_year,
       MONTH(payment_date) AS payment_month,
       SUM(amount) AS total_amount
FROM sakila.payment
GROUP BY customer_id,
         YEAR(payment_date),
         MONTH(payment_date)
ORDER BY customer_id, payment_year, payment_month;   

#4.2 Year wise payments 

SELECT customer_id,
	   year(payment_date) AS payment_year,
       SUM(amount) AS total_amount
FROM sakila.payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, payment_year;

#4.3 Week wise payments

SELECT customer_id,
       YEARWEEK(payment_date,1) AS payment_year_week,
       SUM(amount) AS total_amount
FROM sakila.payment
GROUP BY customer_id, YEARWEEK(payment_date,1)
ORDER BY customer_id, payment_year_week;
----------------------------------------------------------------
# Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date
    
SELECT
      CASE
          WHEN MOD(YEAR('2024-01-01'), 400) = 0
	   OR(
          MOD(YEAR('2024-01-01'), 4) = 0
          AND MOD(YEAR('2024-01-01'), 100) != 0
          )
          THEN 'Leap Year'
          ELSE 'Not a Leap Year'
          END AS leap_year_check;
---------------------------------------------------------------------
# Display number of days remaining in the current year from today.

SELECT DATEDIFF(
       MAKEDATE(YEAR(CURDATE()) +1, 1),
	   CURDATE()
       ) AS days_remaining;
---------------------------------------------------------------------
# Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.       
  
SELECT payment_id,
         customer_id,
         payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment;       
-----------------------------------------------------------------------         
