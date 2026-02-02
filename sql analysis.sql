SELECT * FROM customer_shopping.customer;
/*SELECT gender, SUM(`Purchase Amount (USD)`) AS revinue
from customer
group by Gender*/
/*which customer used a discount but still spent more then the avarage purchase amount? */
-- customers who used discount but spent above average
/*SELECT 
    `Customer ID`, 
    `Purchase Amount (USD)`
FROM customer
WHERE `Discount Applied` = 'Yes'
AND `Purchase Amount (USD)` >= (
    SELECT AVG(`Purchase Amount (USD)`) 
    FROM customer
);*/

/*q3.which are the top 5 product's with the highest avarage review rating's?*/
SELECT 
    `Item Purchased`,
    AVG(`Review Rating`) AS avg_rating
FROM customer
GROUP BY `Item Purchased`
ORDER BY avg_rating DESC
LIMIT 5;

