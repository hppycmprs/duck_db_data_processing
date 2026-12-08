-- a) Count number of Data engineers jobs. For simplicity just go for job_title Data Engineer.
SELECT COUNT(job_title) FROM cleaned_salaries;

-- b) Count number of unique job titles in total.
SELECT COUNT(DISTINCT job_title) FROM cleaned_salaries;

-- c) Find out how many jobs that goes into each salary level.
SELECT salary_level, COUNT(*) as no_of_jobs FROM cleaned_salaries GROUP BY salary_level ORDER BY MIN(salary_monthly_SEK);

-- d) Find out the median and mean salaries for each seniority levels.
SELECT 
    experience_level, 
    MEDIAN(salary_monthly_SEK) as median_salary, 
    ROUND(AVG(salary_monthly_SEK)) as average_salary 
FROM cleaned_salaries 
GROUP BY experience_level;

