-- LeetCode 1193. Monthly Transactions I (Basic Aggregate Functions)
-- Solved: Thu 17 Dec 2026 · Day 24 Week 4
-- Lesson: one output row per month + country → both are GROUP BY keys (piles), not a WHERE/BETWEEN filter.
--         LEFT(trans_date, 7) turns '2018-12-18' into '2018-12' (the month).
--         Conditional totals: CASE decides what each row adds, SUM adds it up inside each pile.
--         BUG I hit: COUNT(CASE ... THEN amount ELSE 0 END) counted declined rows too,
--         because COUNT counts every NON-NULL value and 0 is not NULL.
--         Habits: SUM → always ELSE 0 · COUNT → never ELSE 0 (no ELSE = NULL = skipped).

select
    left(trans_date, 7) as month,
    country,
    count(*) as trans_count,
    sum(case when state = 'approved' then 1 else 0 end) as approved_count,
    sum(amount) as trans_total_amount,
    sum(case when state = 'approved' then amount else 0 end) as approved_total_amount
from Transactions
group by month, country;