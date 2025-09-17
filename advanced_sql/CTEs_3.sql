WITH required_skills AS (
    SELECT
        company_dim.company_id,
        COUNT(DISTINCT(skill_id)) AS unique_skill_count
    FROM company_dim
    LEFT JOIN
        job_postings_fact
    ON company_dim.company_id = job_postings_fact.company_id
    LEFT JOIN
        skills_job_dim
    ON job_postings_fact.job_id = skills_job_dim.job_id
    GROUP BY
        company_dim.company_id
),

highest_salary AS (
    SELECT 
        company_id,
        MAX(salary_year_avg) AS highest_avg_salary
    FROM
        job_postings_fact
    WHERE job_postings_fact.job_id IN (SELECT job_id FROM skills_job_dim)
    GROUP BY
        company_id
)

SELECT
    company_dim.name,
    required_skills.unique_skill_count,
    highest_salary.highest_avg_salary
FROM company_dim
LEFT JOIN
    required_skills
ON company_dim.company_id = required_skills.company_id
LEFT JOIN
    highest_salary
ON required_skills.company_id = highest_salary.company_id
ORDER BY
    company_dim.name


