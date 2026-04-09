-- Q1 Last booked room per user
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) rn
    FROM bookings
) t
WHERE rn = 1;

-- Q2 Billing in Nov 2021
SELECT b.booking_id,
SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(b.booking_date)=11 AND YEAR(b.booking_date)=2021
GROUP BY b.booking_id;

-- Q3 Bills Oct >1000
SELECT bill_id,
SUM(item_quantity * item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id=i.item_id
WHERE MONTH(bill_date)=10 AND YEAR(bill_date)=2021
GROUP BY bill_id
HAVING SUM(item_quantity * item_rate) > 1000;

-- Q4 Most & least ordered item per month
WITH monthly_items AS (
SELECT MONTH(bill_date) m, item_name,
SUM(item_quantity) qty
FROM booking_commercials bc
JOIN items i ON bc.item_id=i.item_id
WHERE YEAR(bill_date)=2021
GROUP BY m,item_name)
SELECT * FROM monthly_items;

-- Q5 2nd highest bill per month
WITH bills AS (
SELECT MONTH(bill_date) m, bill_id,
SUM(item_quantity * item_rate) amount,
RANK() OVER (PARTITION BY MONTH(bill_date) ORDER BY SUM(item_quantity * item_rate) DESC) rnk
FROM booking_commercials bc
JOIN items i ON bc.item_id=i.item_id
GROUP BY m,bill_id)
SELECT * FROM bills WHERE rnk=2;