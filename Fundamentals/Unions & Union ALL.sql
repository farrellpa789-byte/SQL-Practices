-- Union = not included duplicates
-- Requirement = must have the same number of columns and the same data types

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    january_jobs

UNION 

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    february_jobs


UNION

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    march_jobs


-- Union All = included duplicates

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    january_jobs

UNION ALL

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    february_jobs


UNION ALL

SELECT
    job_title_short,
    company_id, 
    job_location
FROM
    march_jobs























