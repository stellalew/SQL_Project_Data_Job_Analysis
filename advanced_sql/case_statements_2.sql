SELECT
    COUNT(DISTINCT(company_id)),
    CASE
        WHEN job_work_from_home = TRUE THEN 'WFH'
        WHEN job_work_from_home = FALSE THEN 'On Site'
    END AS wfh_category
FROM
    job_postings_fact
GROUP BY
    wfh_category
