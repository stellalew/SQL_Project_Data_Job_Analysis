with salary_per_country AS (
    SELECT
        job_country,
        AVG(salary_year_avg) AS avg_yearly_salary
    FROM
        job_postings_fact
    GROUP BY
        job_country
)

SELECT
    job_id,
    company_dim.name,
    job_title,
    salary_year_avg,
    job_postings_fact.job_country,
    job_postings_fact.salary_year_avg AS salary_rate,
    CASE
        WHEN job_postings_fact.salary_year_avg > salary_per_country.avg_yearly_salary THEN 'Above Average'
        ELSE 'Below Average'
    END AS salary_avg,
    EXTRACT(MONTH FROM job_postings_fact.job_posted_date) AS job_posted_month
FROM job_postings_fact
INNER JOIN company_dim
ON job_postings_fact.company_id = company_dim.company_id
INNER JOIN salary_per_country
ON job_postings_fact.job_country = salary_per_country.job_country
ORDER BY
    job_posted_month DESC