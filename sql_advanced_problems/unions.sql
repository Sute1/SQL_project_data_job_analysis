SELECT  first_quarter_job_postings.job_title_short,
        first_quarter_job_postings.job_location,
        first_quarter_job_postings.job_via,
        first_quarter_job_postings.job_posted_date::DATE
FROM 
(
    SELECT * 
    FROM january_jobs
    UNION ALL 
    SELECT * 
    FROM february_jobs
    UNION ALL 
    SELECT * 
    FROM march_jobs
    ) AS first_quarter_job_postings
WHERE salary_year_avg > 70000
;