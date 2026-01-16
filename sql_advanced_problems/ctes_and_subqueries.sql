SELECT
    company_id,
    name AS company_name
FROM 
    company_dim
WHERE company_id IN 
    (
    SELECT 
        company_id
    FROM 
        job_postings_fact
    WHERE
        job_no_degree_mention = true
    )
;

WITH company_job_count AS(
    SELECT 
        company_id,
        COUNT(company_id) AS number_of_jobs
    FROM 
        job_postings_fact
    GROUP BY 
        company_id)

SELECT 
    company_dim.name AS company_name,
    company_job_count.number_of_jobs
FROM company_dim
LEFT JOIN 
    company_job_count ON 
    company_job_count.company_id = company_dim.company_id
ORDER BY number_of_jobs DESC
;

SELECT
    company_dim.name AS company_name,
    COUNT(job_postings_fact.company_id) AS number_of_jobs
FROM 
    company_dim 
LEFT JOIN 
    job_postings_fact ON 
    company_dim.company_id = job_postings_fact.company_id
GROUP BY 
    company_dim.name 
ORDER BY 
    number_of_jobs DESC
; 