SELECT '2023-01-01'::date AS date_value,
        '123'::integer AS integer_value,
        'true'::boolean AS boolean_value,
        '3.14'::REAL AS real_value
FROM 
    job_postings_fact

SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date::DATE AS date
FROM
    job_postings_fact


SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date::TIMESTAMP AS date_time
FROM
    job_postings_fact    

SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT(MONTH FROM job_posted_date) AS month,
    EXTRACT(DAY FROM job_posted_date) AS day,
    EXTRACT(YEAR FROM job_posted_date) AS year
FROM
    job_postings_fact