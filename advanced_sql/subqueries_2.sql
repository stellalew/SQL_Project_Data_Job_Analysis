SELECT
    company_job_counts.company_id,
    name,
    job_count,
    CASE
        WHEN job_count < 10 THEN 'Small'
        WHEN job_count BETWEEN 10 AND 50 THEN 'Medium'
        WHEN job_count > 50 THEN 'Large'
    END AS size_category
FROM (
    SELECT
        company_id,
        COUNT(job_id) AS job_count
    FROM job_postings_fact
    GROUP BY
        company_id
)
AS company_job_counts
INNER JOIN
    company_dim
ON company_job_counts.company_id = company_dim.company_id
ORDER BY
    company_job_counts.company_id