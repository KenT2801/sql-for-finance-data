-- join

select * 
from employee_demographics;

select * 
from employee_salary;

select * 
from employee_demographics dem
right join employee_salary sal
	on dem.employee_id = sal.employee_id
;


-- outer joins
select *
from employee_demographics dem
left join employee_salary sal
	on dem.employee_id = sal.employee_id
;


-- self join
select emp1.employee_id emp_santa,
emp1.first_name first_name_santa,
emp1.last_name last_name_santa,
emp2.employee_id emp_id,
emp2.first_name first_name_emp,
emp2.last_name last_name_emp
from employee_salary emp1
join employee_salary emp2
	on emp1.employee_id + 1 =emp2.employee_id
;

-- joining multiple tables together 
select * 
from employee_demographics dem
inner join employee_salary sal
	on dem.employee_id = sal.employee_id
inner join parks_departments pd
	on sal.dept_id=pd.department_id
;

select * 
from parks_departments;


