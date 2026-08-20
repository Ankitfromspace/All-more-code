SELECT customer_id ,
CASE customer_id 
	WHEN 2 THEN 'Winner'
	WHEN 5 THEN 'Second'
	ELSE 'Not a winner'
END AS raffle_contest
FROM customer