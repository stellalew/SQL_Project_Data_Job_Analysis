SELECT 
    skills,
    ROUND(AVG(salary_year_avg),0) AS average_salary
FROM
    job_postings_fact
INNER JOIN
    skills_job_dim
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN
    skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    average_salary DESC
LIMIT 25

/*
Top 3 Trends in High-Paying Data Analyst Skills:

Big Data Engineering Skills Lead - PySpark ($208k), Databricks ($142k), and distributed computing tools dominate the highest salaries, showing data analysts need advanced technical capabilities beyond basic analysis
DevOps & Cloud Integration Premium - Development tools (BitBucket $189k, GitLab $155k), infrastructure skills (Kubernetes $133k, Linux $137k), and cloud platforms command top dollar as analysts become more engineering-focused
AI/ML Specialization Pays - Automated ML platforms (DataRobot $155k, Watson $161k) and advanced programming languages (Swift $154k, Golang $145k) show the highest premiums go to specialized, cutting-edge technical skills rather than traditional analytics tools

*/
