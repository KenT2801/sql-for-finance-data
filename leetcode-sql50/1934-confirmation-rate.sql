-- 1934 Confirmation Rate (LeetCode SQL 50, Basic Joins), 8 Dec 2026
-- Lesson: AVG(condition) = rate. action = 'confirmed' returns 1/0 per row, so AVG = confirmed / total.
--         IFNULL(x, 0) turns no-request users from NULL to 0.
--         After a LEFT JOIN, GROUP BY the base table's column (s.user_id): grouping by c.user_id
--         merges all no-request users into one NULL group. Alias must match exactly.
select s.user_id, round(ifnull(avg(action='confirmed'),0),2) as confirmation_rate
from signups s left join confirmations c 
on s.user_id = c.user_id
group by s.user_id;