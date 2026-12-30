-- Data cleaning 

SELECT * 
FROM layoffs;

-- 1. Remove Duplicates
-- 2. Standardize the data
-- 3. Null values or blank values 
-- 4. remove any columns or rows, there are instances where you can do this, but also where you shouldn't do this 

create table layoffs_staging
like layoffs;

SELECT * 
FROM layoffs_staging;

insert layoffs_staging
select * 
from layoffs;

select *, 
row_number() over ( 
partition by company, industry, total_laid_off, percentage_laid_off, `date`) as row_num
from layoffs_staging;

-- 1. Remove Duplicates
-- put identical rows in the same pile and number them with row_number() , partition over ervery columns
with duplicate_cte as 
(
select *, 
row_number() over ( 
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging
)
select * 
from duplicate_cte
where row_num > 1;


select * 
from layoffs_staging
where company = 'Casper';


with duplicate_cte as 
(
select *, 
row_number() over ( 
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging
)
delete  
from duplicate_cte
where row_num > 1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
`row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * 
from layoffs_staging2;

insert into layoffs_staging2
select *, 
row_number() over ( 
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging;

delete
from layoffs_staging2
where row_num > 1;

select * 
from layoffs_staging2;

SET SQL_SAFE_UPDATES = 1;

-- 2. standardizing data

select company, trim(company) 
from layoffs_staging2;

update layoffs_staging2
set company = trim(company);

SET SQL_SAFE_UPDATES = 0;

select distinct industry
from layoffs_staging2
;

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%'; 

select distinct location 
from layoffs_staging2
order by 1;

select distinct country 
from layoffs_staging2
order by 1;

-- update US where there is a . at the end

select distinct country, trim(trailing '.' from country) 
from layoffs_staging2
order by 1  ; 


update layoffs_staging2
set country = trim(trailing '.' from country)
where country like 'United States%';

select * 
from layoffs_staging2;


select `date`
from layoffs_staging2;

 update layoffs_staging2
 set `date` = str_to_date(`date`, '%m/%d/%Y');

alter table layoffs_staging2
modify column `date` date; 

-- step 3: working with nulls and blank values 
select * 
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select *
from layoffs_staging2
where industry is null 
or industry = '';

select * 
from layoffs_staging2
where company like 'Bally%'; 

select t1.industry , t2.industry 
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
	and t1.location = t2.location
where (t1.industry is null or t1.industry = '') and t2.industry is not null;

-- this may not work cause t2.industry is not null, it might be blank cause blank is still not null, 
-- then sql will replace the blank with another blank value
update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
	and t1.location = t2.location
set t1.industry = t2.industry
where (t1.industry is null or t1.industry = '')  and t2.industry is not null;

-- that's why we set all industry blank to make it null 
update layoffs_staging2
set industry = null 
where industry = '';

-- and then this will work with only null on one hand
update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
	and t1.location = t2.location
set t1.industry = t2.industry
where t1.industry is null and t2.industry is not null;

SELECT company, location, industry
FROM layoffs_staging2
WHERE industry IS NULL OR industry = '';


select * 
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

-- we need to delete cause we can't trust the data being null, and these data are necessary for further analysis so 
-- we can't risk it
delete
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select * 
from layoffs_staging2;

-- step 4: remove any columns or rows, there are instances where you can do this, but also where you shouldn't do this 
-- drop the row_num column, we don't need it anymore
alter table layoffs_staging2
drop column row_num; 


