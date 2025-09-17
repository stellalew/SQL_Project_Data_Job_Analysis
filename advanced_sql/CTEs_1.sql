WITH job_title_count AS (
    SELECT
        company_id,
        COUNT(DISTINCT(job_title)) AS num_job_title
    FROM
        job_postings_fact
    GROUP BY
        company_id
)

SELECT
    name,
    num_job_title
FROM
    company_dim
INNER JOIN
    job_title_count
ON company_dim.company_id = job_title_count.company_id
ORDER BY
    num_job_title DESC
LIMIT 10
