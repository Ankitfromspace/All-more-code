
-- SELECT gender , name , total , 
-- 	ROW_NUMBER() OVER(ORDER BY total DESC) AS popularity , 
-- 	RANK() OVER(ORDER BY total DESC) AS popularity_R ,
-- 	DENSE_RANK() OVER(ORDER BY total DESC) AS popularity_D
-- FROM baby_names;

-- Partition of gender
-- SELECT gender , name , total , 
-- ROW_NUMBER() OVER(PARTITION BY Gender ORDER BY total DESC) AS popularity
-- FROM baby_names;

-- Top 3 based on each gender
-- SELECT gender , name , total , r FROM
-- (SELECT gender, name , total ,
-- ROW_NUMBER() OVER(PARTITION BY gender ORDER BY total DESC) AS r
-- FROM baby_names)
-- WHERE r <=3;

-- SELECT gender , name , total ,
-- FIRST_VALUE(total) OVER(ORDER BY total DESC)
-- FROM baby_names

-- SELECT gender , name , total ,
-- NTH_VALUE(total,4) OVER(ORDER BY total DESC)
-- FROM baby_names






