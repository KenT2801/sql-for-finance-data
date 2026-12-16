-- window functions 

-- example 1: group by to get the avg(salary) for each gender
select gender, avg(salary) as avg_salary
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
;

-- example 1: group by to get the avg(salary) for each gender, but we also want the first_name, last_name
select dem.first_name, dem.last_name, gender, avg(salary) as avg_salary
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by dem.first_name, dem.last_name, gender
;

-- example 2:this is avg salary of the entire column
select gender, avg(salary) over()
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- example 3: just like how we did with group by gender, to get the avg(salary)
select dem.first_name, dem.last_name, gender, avg(salary) over(partition by gender)
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

#The point of the three examples is that GROUP BY can't show every person and their group's average at the same time. A window function can.

-- rolling total , the sum is slowly increased and added on by each employee salary
select dem.employee_id, dem.first_name, dem.last_name, salary, gender, 
sum(salary) over(partition by gender order by dem.employee_id) as rolling_total
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- 
select  dem.employee_id, dem.first_name, dem.last_name, salary, gender,
row_number() over(partition by gender order by salary desc) as row_num, 
rank() over(partition by gender order by salary desc) as rank_num,
dense_rank() over(partition by gender order by salary desc) as desk_rank_num
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
;


-- mini exercise 
# for each gender, show only the single highest-paid employee, only show 1. 
# ORDER BY salary DESC, dem.employee_id means: sort by salary, highest first. Only if two salaries are equal, sort those two by employee_id, smallest first.
#-> deterministic, same data in, same result out, every time, 
select full_name, gender, salary, row_num
from 
(
	select concat(dem.first_name, ' ', dem.last_name) full_name, gender, salary, 
row_number() over (partition by gender order by salary desc, dem.employee_id) as row_num
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
) as t
where row_num = 1;

#2nd-highest salary employee per gender, if there is a tie-breaker, it will show 2 
select full_name, gender, salary, dense_rank_num
from 
(
	select concat(dem.first_name, ' ', dem.last_name) full_name, gender, salary, 
dense_rank() over (partition by gender order by salary desc) as dense_rank_num
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
) as t
where dense_rank_num = 2;

-- For each gender, show the top 2 earners. If someone ties with the 2nd place, include them too. Nobody who ties should be left out, and positions should count everyone ahead of them.

#2nd-highest salary employee per gender, if there is a tie-breaker, it will show 2 
select full_name, gender, salary, rank_num
from 
(
	select concat(dem.first_name, ' ', dem.last_name) full_name, gender, salary, 
rank() over (partition by gender order by salary desc) as rank_num
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id = sal.employee_id
) as t
where rank_num <= 2;    
