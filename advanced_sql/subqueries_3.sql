SELECT
    company_dim.name
FROM    
    company_dim
INNER JOIN (
    SELECT
        company_id,
        AVG(salary_year_avg) AS avg_yearly_salary
    FROM
        job_postings_fact
    GROUP BY
        company_id
)
AS avg_salary_per_company
ON company_dim.company_id = avg_salary_per_company.company_id
WHERE
    avg_salary_per_company.avg_yearly_salary > (SELECT AVG(salary_year_avg) FROM job_postings_fact)