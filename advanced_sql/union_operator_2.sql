SELECT
    first_quarter_jobs.job_id,
    job_title_short,
    job_location,
    job_via,
    salary_year_avg,
    skills_dim.skills,
    skills_dim.type
FROM (
    SELECT *
    FROM january_job

    UNION ALL

    SELECT *
    FROM february_job

    UNION ALL

    SELECT *
    FROM march_job
) AS first_quarter_jobs
LEFT JOIN skills_job_dim
ON first_quarter_jobs.job_id = skills_job_dim.job_id
LEFT JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    salary_year_avg > 70000
ORDER BY
    first_quarter_jobs.job_id