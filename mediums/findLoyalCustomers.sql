/* Write your T-SQL query statement below */

SELECT customer_id 
FROM customer_transactions 
GROUP BY customer_id
HAVING count(CASE WHEN  transaction_type ='purchase' THEN  1 ELSE NULL END) >=3
AND round(count(CASE WHEN transaction_type='refund' THEN 1 ELSE NULL END )*1.00 /count(*),2) < 0.2
AND datediff(day,MIN(transaction_date),MAX(transaction_date))>=30  
ORDER BY  customer_id