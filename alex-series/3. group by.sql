-- where clause

select * 
from employee_demographics
where (first_name = 'Leslie' and age = 44) or age > 55;


-- like statement
-- % : anything and _: one element 
select *
from employee_demographics
where birth_date like '1989%';
