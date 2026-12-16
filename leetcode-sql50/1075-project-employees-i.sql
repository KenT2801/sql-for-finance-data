-- LeetCode 1075. Project Employees I (Basic Aggregate Functions)
-- Solved: Wed 16 Dec 2026 · Day 23 Week 4
-- Lesson: AVG per group + ROUND(x, 2). Before worrying about edge cases, read the schema:
--         employee_id in Project is a foreign key to Employee (every project employee exists),
--         and experience_years is NOT NULL, so an INNER JOIN loses nothing and AVG skips nothing.
--         If a project could have no matching employee, you'd need a LEFT JOIN from Project.

select project_id, round(avg(experience_years), 2) as average_years
from Project p
join Employee e
    on p.employee_id = e.employee_id
group by project_id;