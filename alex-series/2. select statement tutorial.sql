SELECT * from employee_demographics;

SELECT first_name,
last_name,
birth_date,
age,
(age + 10)*10
from employee_demographics;
#PEMDAS OPERATION 

select distinct first_name, gender
#the combination between first_name and gender now is unique
from employee_demographics;
