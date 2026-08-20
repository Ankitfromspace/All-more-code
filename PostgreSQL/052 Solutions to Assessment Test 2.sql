-- Question no 1
-- SELECT * FROM cd.facilities;

-- Question no 2
-- SELECT name , membercost FROM cd.facilities;

-- Question no 3
-- SELECT * FROM cd.facilities
-- WHERE membercost > 0;

-- -- Question no 4
-- SELECT facid , name , membercost , monthlymaintenance FROM cd.facilities
-- WHERE membercost > 0 AND membercost < ((1/50.0) * monthlymaintenance);
-- NOTE HERE , 1/50 DOESNT WORK AS it gives 0 AS IT GIVES THE WHOLE VALUE AS 0 , SO DONT MAKE 
-- SILLY MISTAKE

-- Question no 5
-- SELECT * FROM cd.facilities
-- WHERE name ILIKE '%Tennis%';

-- Question no 6
-- SELECT * FROM cd.facilities
-- WHERE facid IN (1,5);

-- Question no 7
-- SELECT memid,surname,firstname,joindate FROM cd.members
-- WHERE joindate >='2012-09-01';

-- Question no 8
-- SELECT DISTINCT(surname) FROM cd.members
-- ORDER BY surname ASC
-- LIMIT 10;

-- Question no 9
-- SELECT joindate FROM cd.members
-- ORDER BY joindate DESC
-- LIMIT 1;

-- OR
-- SELECT MAX(joindate) FROM cd.members


-- Question no 10
-- SELECT COUNT(*) FROM cd.facilities
-- WHERE guestcost >= 10;

-- Question no 11
-- SELECT facid , SUM(slots) FROM cd.bookings 
-- WHERE starttime >= '2012-09-01' AND starttime <='2012-10-01'
-- GROUP BY facid
-- ORDER BY SUM(slots);

-- Question no 12
-- SELECT facid , SUM(slots) FROM cd.bookings
-- GROUP BY facid
-- HAVING SUM(slots) > 1000
-- ORDER BY facid;

-- Question no 13
-- SELECT starttime AS start , name FROM cd.bookings
-- INNER JOIN cd.facilities
-- ON cd.bookings.facid = cd.facilities.facid
-- WHERE name ILIKE 'Tennis%' AND starttime >= '2012-09-21' AND starttime <= '2012-09-22'
-- ORDER BY start ASC;

-- Question no 14
SELECT starttime FROM cd.bookings
INNER JOIN cd.members
ON cd.bookings.memid = cd.members.memid
WHERE firstname = 'David' AND surname = 'Farrell';


