-- LeetCode 1251. Average Selling Price (Basic Aggregate Functions)
-- Solved: Tue 15 Dec 2026 · Day 22 Week 4
-- Lesson: 1. Range join: ON can hold several conditions, not just "=":
--            product must match AND purchase_date BETWEEN start_date AND end_date.
--         2. ON/WHERE only decide which rows stay; only SUM/AVG + GROUP BY combine rows.
--            Average price = SUM(price * units) / SUM(units), not (price * units) / units.
--         3. LEFT JOIN from Prices keeps products that were never sold;
--            their UnitsSold columns are NULL, so wrap the result in IFNULL(..., 0).
--         4. After a LEFT JOIN, SELECT and GROUP BY the base table's columns (p.product_id).

select p.product_id, ifnull(round(sum(price*units)/sum(units),2),0) as average_price
from Prices p left join UnitsSold u
on p.product_id = u.product_id and
u.purchase_date between p.start_date and p.end_date
group by p.product_id;
