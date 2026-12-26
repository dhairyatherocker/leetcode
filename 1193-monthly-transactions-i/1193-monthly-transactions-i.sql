# Write your MySQL query statement below
SELECT DATE_FORMAT(T.trans_date, '%Y-%m') AS month,T.country AS country ,
COUNT(*) AS trans_count,SUM(CASE WHEN T.state='approved' THEN 1 ELSE 0 END) AS approved_count,SUM(T.amount) AS trans_total_amount,SUM(CASE WHEN T.state='approved' THEN T.amount ELSE 0 END) AS approved_total_amount
FROM Transactions AS T 
GROUP BY T.country,YEAR(T.trans_date),MONTH(T.trans_date)
