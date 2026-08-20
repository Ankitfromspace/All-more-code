SELECT first_table.title , second_table.title,first_table.length FROM film as first_table
JOIN film as second_table ON 
first_table.film_id != second_table.film_id
AND first_table.length = second_table.length