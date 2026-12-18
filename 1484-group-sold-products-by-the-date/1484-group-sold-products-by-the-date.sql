# Write your MySQL query statement below
SELECT A.sell_date AS sell_date,COUNT(DISTINCT product)  AS num_sold, GROUP_CONCAT(DISTINCT product 
ORDER BY product 
SEPARATOR ',') AS products
FROM  Activities AS A
GROUP BY A.sell_date
ORDER BY  A.sell_date,A.product