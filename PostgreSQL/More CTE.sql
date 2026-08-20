WITH customer_totals AS (
  SELECT 
    customer.customer_id,
    first_name || ' ' || last_name AS name,
    SUM(amount) AS total_paid
  FROM customer
  INNER JOIN payment ON customer.customer_id = payment.customer_id
  GROUP BY customer.customer_id, first_name, last_name
)
SELECT name, total_paid,
  RANK() OVER (ORDER BY total_paid DESC)
FROM customer_totals;