-- Question 1
-- SELECT customer_id , COUNT(amount) FROM payment
-- GROUP BY customer_id
-- HAVING COUNT(amount) >= 40;

-- Question 2
SELECT customer_id , SUM(amount) FROM payment
WHERE staff_id = 2 
GROUP BY staff_id , customer_id
HAVING SUM(amount) > 100;


