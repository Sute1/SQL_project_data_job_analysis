--Identify the top 5 skills most frequently mentioned in job postings
--the skill are in the skills_dim table, skill & job IDs in the skills_job_dim table

WITH number_of_jobs AS
    (
        SELECT 
            COUNT(job_id) AS total_jobs,
            skill_id
        FROM 
            skills_job_dim
        GROUP BY 
            skill_id
    )

SELECT 
    skills_dim.skills,
    number_of_jobs.total_jobs
FROM skills_dim 
LEFT JOIN 
    number_of_jobs ON 
    number_of_jobs.skill_id = skills_dim.skill_id
ORDER BY 
    total_jobs DESC
;

-- determine the size category for each company by number of jobs posted(<10:small, <50:meduim, >50:large)
-- with subqueries
SELECT 
    company_dim.name AS company_name,
    total_jobs,
    CASE
        WHEN total_jobs < 10 THEN 'small'
        WHEN total_jobs BETWEEN 10 AND 50 THEN 'medium'
        WHEN total_jobs > 50 THEN 'large'
    END AS company_size
FROM 
    (
        SELECT
            company_id,
            COUNT(job_id) AS total_jobs
        FROM 
            job_postings_fact 
        GROUP BY 
            company_id
    ) AS company_jobs
LEFT JOIN 
    company_dim ON 
    company_dim.company_id = company_jobs.company_id

;
--with cte
WITH company_jobs AS 
    (
        SELECT
            company_id,
            COUNT(job_id) AS total_jobs
        FROM 
            job_postings_fact 
        GROUP BY 
            company_id
    )
SELECT
    company_dim.name AS company_name,
    total_jobs,
    CASE 
        WHEN total_jobs < 10 THEN 'small'
        WHEN total_jobs BETWEEN 10 AND 50 THEN 'medium'
        WHEN total_jobs > 50 THEN 'large'
    END AS company_size
FROM 
    company_jobs
LEFT JOIN 
    company_dim ON 
    company_dim.company_id = company_jobs.company_id
;

--identify the top 5 in demand skills for remote jobs 

SELECT 
    skills,
    (
        COUNT(job_id)
        
    )
    
FROM skills_dim 
WHERE job_id IN 
    (
        SELECT job_id
        FROM job_postings_fact 
        WHERE job_work_from_home = TRUE 
    )
GROUP BY skills 
ORDER BY total_jobs DESC 
;

SELECT 
    skills,
    COUNT(job_id) AS total_jobs
FROM skills_dim 
LEFT JOIN 
    skills_job_dim ON 
    skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_id IN 
    (
        SELECT 
            job_id
        FROM   
            job_postings_fact 
        WHERE 
            job_work_from_home = TRUE AND
            job_title_short = 'Data Analyst'
    )
GROUP BY 
    skills 
ORDER BY 
    total_jobs DESC
LIMIT 5 
;