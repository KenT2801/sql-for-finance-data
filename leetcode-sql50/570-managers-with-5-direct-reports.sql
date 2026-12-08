-- 570 Managers with at Least 5 Direct Reports (LeetCode SQL 50, Basic Joins), 8 Dec 2026
-- Lesson: self-join = one table, two nicknames (e = employee, m = manager).
--         "an employee's managerId equals a manager's id". A manager appears once per report.
--         HAVING filters groups after GROUP BY; WHERE filters rows before.
select m.name
from employee e join employee m
on e.managerId = m.id
group by e.managerId
having count(e.id) >= 5;