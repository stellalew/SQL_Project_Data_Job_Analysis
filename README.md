# Introduction
Taking a closer look at the data job market! This project focuses on data analyst role, exploring top-paying jobs, in-demand skills, and where high demand meets high salary in data analytics.

Want to check out some SQL queries? [project_sql folder](/project_sql/)

# Background
Wanting to understand the data analyst job market more, this project was created to pinpoint top-paid and in-demand skills.

### My SQL queries will give insights to the following questions:

1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used
I used several key tools to dive deep into the data analyst job market:

- **SQL:** The most used tool for my analysis, allowing me to gather data and generate insights.
- **PostgreSQL:** The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code:** My go-to for managing database and executing SQL queries.
- **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis.

# The Analysis
Every query in the project aimed at investigating specific aspects of the data analyst job market. Here's how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the top-paying roles, I filtered data analyst positions by average yearly salary and job location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT 
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim
ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
```
Below is the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** The 10 highest paying data analyst roles range from $184,000 to $650,000, indicating significant salary potential in the field.
- **Diverse Employers:** Companies like Meta, AT&T, and SmartAsset are among those who offer high paying salaries, showing a broad interest across multiple industries.
- **Job Title Variety:** The dataset reveals considerable variation in job titles—from Data Analyst to Director of Analytics—demonstrating the wide range of responsibilities and specialized areas that characterize the data analytics profession.

### 2. Skills for Top Paying Jobs
To discover the skills required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high paying roles.

```sql
WITH top_paying_jobs AS (
    SELECT 
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim
    ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT
    top_paying_jobs.*,
    skills AS job_skills
FROM 
    top_paying_jobs
INNER JOIN
    skills_job_dim
ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN
    skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC
```

Analysis of the highest-paying data analyst roles reveals that SQL appears in all top positions, while Python is required in 7 of the 10 listings, establishing these as essential skills for commanding top-tier salaries. High earners are also expected to master cloud technologies and advanced analytics tools, with Tableau appearing in 6 positions and various cloud platforms (AWS, Azure, Snowflake) featured prominently. This suggests that maximizing earning potential requires building expertise beyond foundational skills into specialized technical domains.

### 3. In-Demand Skills for Data Analysts
This query helped identify the most frequently sought after skills in job postings.

```sql
SELECT 
    skills,
    COUNT(job_postings_fact.job_id) AS demand_count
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
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5
```
| Skill     | Demand Count |
|-----------|--------------|
| SQL       | 7,291        |
| Excel     | 4,611        |
| Python    | 4,330        |
| Tableau   | 3,745        |
| Power BI  | 2,609        |

The data reveals SQL's dominance in the data analyst job market, with demand nearly 60% higher than Excel, the second-ranked skill. Python's strong showing at 4,330 postings highlights the growing importance of programming capabilities alongside traditional analytical tools. The prominence of both Tableau and Power BI demonstrates that employers expect data analysts to not only extract and manipulate data but also communicate insights through compelling visualizations.

### 4. Skills Based On Salary
Exploring the average salary associated with different skills, focusing on work from home jobs. 

```sql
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
```

The data reveals that data analysts who expand into data engineering skills earn substantially more, with PySpark topping the list at $208,172. Python ecosystem tools (Jupyter, Pandas, NumPy) and DevOps platforms (BitBucket, GitLab, Jenkins) consistently show six-figure average salaries, demonstrating that technical depth in specialized areas drives premium compensation beyond foundational analytical skills.

### 5. Most Optimal Skills to Learn

```sql
WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills,
        COUNT(job_postings_fact.job_id) AS demand_count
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
        job_work_from_home = TRUE AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id
),

average_salary AS (
    SELECT 
        skills_dim.skill_id,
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
        skills_dim.skill_id
)

SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    average_salary
FROM
    skills_demand
INNER JOIN
    average_salary
ON skills_demand.skill_id = average_salary.skill_id
WHERE demand_count > 10
ORDER BY
    average_salary DESC,
    demand_count DESC
LIMIT 25 
```

This data reveals the importance of balancing demand with compensation when planning skill development. While Python (236 postings) and Tableau (230 postings) dominate in demand, cloud platforms offer the sweet spot: Snowflake (37 postings, $112,948), Azure (34 postings, $111,225), and AWS (32 postings, $108,317) combine strong market demand with six-figure salaries. Notably, R (148 postings, $100,499) emerges as a strategic choice for those seeking high demand with competitive pay, while niche skills like Go and Hadoop offer premium salaries but limited opportunities.

# What I Learned
This project gave me the opportunity to practice several SQL skills:
- **Multi-table Query Design:** Learn to write SQL queries that combine multiple tables and use functions like WITH clauses for temporary tables.
- **Aggregate Query Techniques:** Leveraging GROUP BY alongside aggregate functions like COUNT() and AVG() to effectively summarize datasets.
- **Analytical Thinking:** Building skills to transform business questions into effective SQL queries that yield meaningful insights.

# Conclusions
This project developed my SQL expertise and uncovered valuable trends in the data analyst job market. The findings guide strategic decisions about skill development and job searching. Focusing on high-demand, well-compensated skills enables aspiring analysts to stand out in a competitive landscape. The analysis reinforces the importance of ongoing learning and staying current with industry developments.