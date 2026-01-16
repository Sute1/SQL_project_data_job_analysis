-- yearly and monthly average salary
SELECT 
        job_title_short,
        AVG(salary_year_avg) AS yearly_avg_sal,
        AVG(salary_hour_avg) AS hourly_avg_sal,
        COUNT(job_id)
FROM    job_postings_fact
WHERE 
        (salary_rate IS NOT NULL OR
        salary_year_avg IS NOT NULL OR
        salary_hour_avg IS NOT NULL) AND 
        job_posted_date > '2023-06-01'
GROUP BY job_title_short 
ORDER BY yearly_avg_sal DESC
LIMIT   10
;

SELECT *
FROM job_postings_fact
LIMIT 15;

--job postings per month without timezone adjusted
SELECT  
        EXTRACT(MONTH FROM job_posted_date) AS job_postings_month,
        COUNT(job_id)
FROM    job_postings_fact
WHERE   EXTRACT(YEAR FROM job_posted_date) = 2023 
GROUP BY job_postings_month
ORDER BY job_postings_month ASC
;

--job postings per month with timezone adjusted
SELECT 
    EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST') AS month,
    COUNT(job_id) AS job_postings 
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM (job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST')) = 2023
GROUP BY month 
ORDER BY month 
;

SELECT  company_dim.name,
        job_title_short,
        job_location
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE   job_health_insurance = TRUE AND 
        (EXTRACT(MONTH FROM job_posted_date) > 3 AND 
        EXTRACT(MONTH FROM job_posted_date) < 7)
LIMIT 15;

SELECT *
FROM company_dim
LIMIT 15;