# Write your MySQL query statement below
SELECT ROUND(COUNT(*)/(SELECT COUNT(DISTINCT DEL.customer_id)
FROM Delivery AS DEL
)*100,2) AS immediate_percentage 
FROM Delivery AS D
WHERE D.order_date=D.customer_pref_delivery_date AND (SELECT COUNT(*)
FROM Delivery AS DE
WHERE DE.customer_id=D.customer_id AND DE.order_date<D.order_date
)=0