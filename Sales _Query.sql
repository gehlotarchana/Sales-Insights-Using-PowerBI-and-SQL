/* 1. Show all date records */
SELECT * 
FROM date;

/* 2. Show transactions in 2020 joined with date table */
SELECT t.*, d.* 
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020;

/* 3. Show transactions in 2019 joined with date table */
SELECT t.*, d.* 
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019;

/* 4. Show total revenue in year 2020 */
SELECT SUM(t.sales_amount) AS total_revenue_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 5. Show total revenue in year 2019 */
SELECT SUM(t.sales_amount) AS total_revenue_2019
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 6. Show average sales amount in year 2020 */
SELECT AVG(t.sales_amount) AS avg_sales_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 7. Show average sales amount in year 2019 */
SELECT AVG(t.sales_amount) AS avg_sales_2019
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 8. Show max sales amount in year 2019 */
SELECT MAX(t.sales_amount) AS max_sales_2019
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 9. Show total revenue in year 2020, January Month */
SELECT SUM(t.sales_amount) AS jan_2020_revenue
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'January' 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 10. Show total revenue in year 2020, February Month */
SELECT SUM(t.sales_amount) AS feb_2020_revenue
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'February' 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 11. Show total revenue in year 2019, January Month */
SELECT SUM(t.sales_amount) AS jan_2019_revenue
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019 
  AND d.month_name = 'January' 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 12. Show total revenue in year 2019, February Month */
SELECT SUM(t.sales_amount) AS feb_2019_revenue
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2019 
  AND d.month_name = 'February' 
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 13. Show total revenue in year 2020 in Chennai (Mark001) */
SELECT SUM(t.sales_amount) AS chennai_revenue_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND t.market_code = 'Mark001';

/* 14. Show total revenue in year 2020 in Mumbai (Mark002) */
SELECT SUM(t.sales_amount) AS mumbai_revenue_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND t.market_code = 'Mark002';

/* 15. Show distinct products in Chennai */
SELECT DISTINCT product_code 
FROM transactions 
WHERE market_code = 'Mark001';

/* 16. Show distinct products in Mumbai */
SELECT DISTINCT product_code 
FROM transactions 
WHERE market_code = 'Mark002';

/* 17. Show total revenue in year 2020, January Month, Chennai */
SELECT SUM(t.sales_amount) AS chennai_jan_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'January' 
  AND t.market_code = 'Mark001'
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 18. Show total revenue in year 2020, February Month, Chennai */
SELECT SUM(t.sales_amount) AS chennai_feb_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'February' 
  AND t.market_code = 'Mark001'
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 19. Show total revenue in year 2020, January Month, Mumbai */
SELECT SUM(t.sales_amount) AS mumbai_jan_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'January' 
  AND t.market_code = 'Mark002'
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');

/* 20. Show total revenue in year 2020, February Month, Mumbai */
SELECT SUM(t.sales_amount) AS mumbai_feb_2020
FROM transactions t 
INNER JOIN date d ON t.order_date = d.date 
WHERE d.year = 2020 
  AND d.month_name = 'February' 
  AND t.market_code = 'Mark002'
  AND t.currency IN ('INR', 'INR\r', 'USD', 'USD\r');
