-- SELECT EXTRACT(YEAR FROM payment_date)
-- FROM payment;

SELECT TO_CHAR(payment_date,'dd-MM-YYYY')
 -- NOTE there are lots of things that i could use instead of MONTH-YYYY , check 
 -- the docs for that 
FROM payment;



