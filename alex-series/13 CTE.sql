-- CTEs 

-- 1) CTE = named temporary result, defined with WITH, used like a table below.
--    Same result as the subquery-in-FROM version further down, just read top to bottom.
with cte_example as 
(
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
)
select avg(avg_sal) 
from cte_example
;

-- 2) A CTE only lives for the ONE statement right after it.
--    After the ; it's gone, so this standalone SELECT fails (table doesn't exist).
select avg(avg_sal) 
from cte_example;


select avg(avg_sal) 
from
(
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
) as example_subquery
;

-- 3) Multiple CTEs: one WITH, separated by commas (no second WITH),
--    then the main query can JOIN them like normal tables.
--    Note: SELECT * here shows employee_id twice (once from each CTE).
-- more complexed CTEs, where we join two at the same time
with cte_example as 
(
select employee_id, gender, birth_date
from employee_demographics 
where birth_date > '1985-01-01'
),
cte_example2 as
(
select employee_id, salary 
from employee_salary
where salary > 50000
)
select *
from cte_example o
join cte_example2 t
on o.employee_id = t.employee_id
;

-- 4) Column list after the CTE name renames the output columns:
--    WITH cte_example (Gender, Avg_sal, ...) AS (...)
--    These names WIN over the aliases inside (avg_sal → Avg_sal).
--    The number of names must match the number of SELECT columns.
with cte_example (Gender, Avg_sal, Max_sal, Min_sal, Count_sal) as 
(
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
)
select *
from cte_example
;



