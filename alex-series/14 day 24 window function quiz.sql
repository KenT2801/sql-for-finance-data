
select * 
from employee_demographics;

select * from employee_salary;

-- D1. Show each employee's name, gender and salary, plus a column with the average salary over everyone, using AVG(salary) OVER().
select sal.first_name, sal.last_name, gender, salary, avg(salary) over() 
from employee_salary sal
join employee_demographics dem
on sal.employee_id = dem.employee_id;

-- D2. Change it to OVER(PARTITION BY gender).
select sal.first_name, sal.last_name, gender, salary, avg(salary) over(partition by gender) 
from employee_salary sal
join employee_demographics dem
on sal.employee_id = dem.employee_id;

-- D3. Change it to SUM(salary) OVER(PARTITION BY gender ORDER BY employee_id).
select sal.employee_id, sal.first_name, sal.last_name, gender, salary, sum(salary) over(partition by gender order by sal.employee_id) 
from employee_salary sal
join employee_demographics dem
on sal.employee_id = dem.employee_id;

-- D4. Keep D3, but partition by dept_id instead of gender.
select sal.dept_id, sal.employee_id, sal.first_name, sal.last_name, gender, salary, sum(salary) over(partition by sal.dept_id order by sal.employee_id) 
from employee_salary sal
join employee_demographics dem
on sal.employee_id = dem.employee_id;

-- D5. Write AVG(salary) with GROUP BY gender as a normal query, next to your D2.
select gender, avg(salary) as avg_salary
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal. employee_id
group by gender ;

-- D6. Top 2 earners per gender, ROW_NUMBER / RANK / DENSE_RANK
with cte as
(
select dem.first_name, dem.last_name, salary, gender, 
row_number() over(partition by gender order by salary desc) row_num,
rank() over(partition by gender order by salary desc) rank_num,
dense_rank() over(partition by gender order by salary desc) dense_rank_num
from employee_demographics dem 
join employee_salary sal 
on dem.employee_id = sal.employee_id 
)
select * 
from cte
where row_num <5 and rank_num <5 and dense_rank_num <5
