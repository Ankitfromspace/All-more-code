-- SELECT title FROM film
-- WHERE film_id IN (SELECT inventory.film_id
-- FROM rental
-- INNER JOIN inventory 
-- ON rental.inventory_id = inventory.inventory_id
-- WHERE return_date BETWEEN '2005-05-29' AND '2005-05-30')

-- -- EXIST OPERATOR
SELECT first_name , last_name FROM customer AS c
WHERE EXISTS (SELECT * FROM payment as p WHERE p.customer_id = c.customer_id 
AND amount > 11)





