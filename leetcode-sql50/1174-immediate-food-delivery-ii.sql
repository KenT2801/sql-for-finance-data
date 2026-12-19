-- LeetCode 1174. Immediate Food Delivery II (Basic Aggregate Functions)
-- Solved: Sat 19 Dec 2026 · Day 26 Week 4
-- Lesson: only each customer's FIRST order counts → ROW_NUMBER() OVER (PARTITION BY customer_id
--         ORDER BY order_date) in a CTE, then WHERE row_num = 1 outside
--         (WHERE runs before SELECT, so it can't see a window function in the same query).
--         Fraction of rows that match = AVG of a 1/0 flag: AVG(CASE ... THEN 1 ELSE 0 END).
--         ELSE 0 is required: without it, non-matches become NULL and AVG skips them → always 1.
--         One row per customer after the filter, so AVG does the "÷ number of first orders".

with firstorders as
(
    select order_date, customer_pref_delivery_date,
    row_number() over (partition by customer_id order by order_date) as row_num
    from Delivery
)
select round(avg(case when order_date = customer_pref_delivery_date then 1 else 0 end) * 100, 2) as immediate_percentage
from firstorders
where row_num = 1;