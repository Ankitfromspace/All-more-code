
-- Question 1
-- SELECT staff_id , COUNT(amount) FROM payment
-- GROUP BY staff_id;
-- So No Staff 2 did the most payments so he will get the bonus

-- Question 2
-- SELECT rating , ROUND(AVG(replacement_cost),3) FROM film
-- GROUP BY rating ;

-- Question 3
SELECT customer_id , SUM(amount) FROM payment
GROUP BY customer_id
ORDER BY SUM(amount) DESC
LIMIT 5;
