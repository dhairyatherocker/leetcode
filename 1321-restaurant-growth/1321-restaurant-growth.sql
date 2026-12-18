# Write your MySQL query statement below
SELECT C1.visited_on AS visited_on,SUM(C2.amount) AS amount,ROUND(SUM(C2.amount)/7,2) AS average_amount
FROM (SELECT DISTINCT visited_on FROM Customer) AS C1  JOIN Customer AS C2 ON C2.visited_on>=DATE_SUB(C1.visited_on,INTERVAL 6 DAY) AND C2.visited_on<=C1.visited_on
WHERE DATE_SUB(C1.visited_on,INTERVAL 6 DAY) IN (
SELECT C.visited_on
FROM Customer AS C    
)
GROUP BY C1.visited_on