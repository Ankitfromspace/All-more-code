SELECT left(first_name,2) ||'.'||last_name||'@sakilacustomer.org'
AS customer_email
FROM customer;