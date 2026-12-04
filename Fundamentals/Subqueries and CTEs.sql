-- SubQuery
SELECT 
    company_id,
    name as company_name
FROM 
    company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = true
    ORDER BY company_id
)

-- CTE
WITH company_job_count AS(
    SELECT
        company_id,
        COUNT(*) AS Total_jobs
    FROM 
        JOB_POSTINGS_FACT
    GROUP BY 
        company_id
)

SELECT 
    company_dim.name as company_name,
    company_job_count.Total_jobs
FROM 
    company_dim
LEFT JOIN  
    company_job_count ON company_job_count.company_id = company_dim.company_id
ORDER BY 
    Total_jobs DESC