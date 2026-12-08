-- 577 Employee Bonus (LeetCode SQL 50, Basic Joins), 8 Dec 2026
-- Lesson: LEFT JOIN keeps employees with no bonus (bonus = NULL).
--         NULL < 1000 is UNKNOWN, so WHERE drops it. Check missing with IS NULL, never = NULL.
select name, bonus
from employee e left join bonus b 
on e.empId = b.empId
where bonus < 1000 or bonus is null;