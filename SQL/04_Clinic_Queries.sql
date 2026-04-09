-- Q1 Revenue by channel
SELECT sales_channel, SUM(amount) revenue
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY sales_channel;

-- Q2 Top 10 customers
SELECT uid, SUM(amount) total_spent
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3 Monthly revenue expense profit
WITH rev AS (
SELECT MONTH(datetime)m, SUM(amount) revenue
FROM clinic_sales GROUP BY m),
exp AS (
SELECT MONTH(datetime)m, SUM(amount) expense
FROM expenses GROUP BY m)
SELECT r.m,
r.revenue, e.expense,
(r.revenue-e.expense) profit,
CASE WHEN (r.revenue-e.expense)>0 THEN 'Profitable'
ELSE 'Not Profitable' END status
FROM rev r JOIN exp e ON r.m=e.m;

-- Q4 Most profitable clinic per city
SELECT city, cid, SUM(amount) profit
FROM clinic_sales cs JOIN clinics c USING(cid)
GROUP BY city,cid;

-- Q5 2nd least profitable clinic per state
SELECT state,cid,SUM(amount) profit
FROM clinic_sales cs JOIN clinics c USING(cid)
GROUP BY state,cid;