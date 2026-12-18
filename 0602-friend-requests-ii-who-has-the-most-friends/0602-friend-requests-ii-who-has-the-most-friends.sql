# Write your MySQL query statement below
SELECT R.ID AS id , COUNT(ID) AS num
FROM ((SELECT requester_id AS ID 
      FROM RequestAccepted AS RA)
      UNION ALL
      (SELECT accepter_id AS ID
      FROM RequestAccepted AS RA)) AS R
GROUP BY R.ID
ORDER BY COUNT(ID) DESC
LIMIT 1
