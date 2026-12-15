select *
from employee_demographics;

select * from employee_salary;

select * from parks_departments;

select sal.first_name, sal.last_name, occupation, salary
from employee_demographics dem inner join employee_salary sal
on dem.employee_id = sal.employee_id;

select sal.first_name, sal.last_name, occupation, salary, gender
from employee_salary sal left join  employee_demographics dem
on dem.employee_id = sal.employee_id
where dem.employee_id is null;


select * 
from parks_departments;

select concat(sal.first_name, ' ', sal.last_name) as full_name, department_name
from employee_demographics dem 
inner join employee_salary sal
on dem.employee_id = sal.employee_id
left join parks_departments dep
on sal.dept_id = dep.department_id
where department_name is null
;
-- so Andy doesn't have a department logged 


select concat(sal.first_name, ' ', sal.last_name) as full_name, avg(salary) average_salary_per_department, department_name
from employee_salary sal
join parks_departments dep
on sal.dept_id = dep.department_id
group by department_name
order by salary desc;

select avg(salary) average_salary_per_department, department_name
from employee_salary sal
join parks_departments dep
on sal.dept_id = dep.department_id
group by department_name
order by avg(salary) desc;




