-- SELECT category , MAX(price) FROM menu_items
-- GROUP BY category;

-- SELECT COUNT(*) FROM (SELECT category , MAX(price) AS max_price FROM menu_items
-- GROUP BY category) AS mp
-- WHERE max_price < 15;
-- The above is a sub query , now writing in CTE

WITH mp AS (SELECT category , MAX(price) AS max_price FROM menu_items
			GROUP BY category)

SELECT COUNT(*) FROM mp
WHERE max_price < 15;


WITH mp AS (SELECT category , MAX(price) AS max_price FROM menu_items
			GROUP BY category)

SELECT COUNT(*) FROM mp
WHERE max_price < (SELECT AVG(max_price) FROM mp);



