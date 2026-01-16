SELECT 
    job_title,
    job_location,
    job_schedule_type,
    job_via,
    salary_year_avg,
    name AS company_name 
FROM 
    job_postings_fact
JOIN ON company_dim ON company_dim.job_id = job_postings_fact.job_id
WHERE 
    salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE AND
    job_title_short = 'Data Analyst'
ORDER BY
    salary_year_avg DESC
LIMIT 15
;

