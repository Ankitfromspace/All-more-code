SELECT customer_id , 
	CASE WHEN (amount > 3) then 'expensive'
	else 'cheap'
	end as cost

FROM payment;