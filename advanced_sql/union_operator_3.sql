SELECT
    skills_dim.skills,
    COUNT(quarter_one.job_id) AS job_count,
    EXTRACT(YEAR FROM job_posted_date) AS year,
    EXTRACT(MONTH FROM job_posted_date) AS month
FROM (
    SELECT *
        FROM january_job

        UNION ALL

        SELECT *
        FROM february_job

        UNION ALL

        SELECT *
        FROM march_job
) AS quarter_one
INNER JOIN
    skills_job_dim
ON quarter_one.job_id = skills_job_dim.job_id
INNER JOIN
    skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
GROUP BY
    skills_dim.skills,
    year,
    month

