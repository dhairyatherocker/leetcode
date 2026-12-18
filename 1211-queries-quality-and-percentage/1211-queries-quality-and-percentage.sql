# Write your MySQL query statement below
SELECT Q.query_name AS query_name,ROUND(SUM(Q.rating/Q.position)/COUNT(*),2) AS quality ,ROUND(COUNT(CASE WHEN Q.rating < 3 THEN 1 END)/COUNT(*)*100,2) AS poor_query_percentage

FROM Queries AS Q
GROUP BY Q.query_name         