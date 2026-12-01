/*
Question: What are the most in-demand skills for data engineers?
-Identify the top 10 in demand skills for data engineers
-Focus on remote job posting
-Why?  Retrieve the 



*/
SELECT 
    sd.skills,
    COUNT(jpf.*) AS demand_count
    
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
ON sjd.skill_id=sd.skill_id

WHERE 
    jpf.job_title_short='Data Engineer' AND
    jpf.job_work_from_home=True
GROUP BY
    sd.skills
ORDER BY 
    demand_count DESC
LIMIT 10;

/*

Here is a quick breakdown of the top demanded skills in Data Engineering:

+
Key Insights
1. SQL: Has the highest demand, with 29,221 mentions, making it the most requested skill in the dataset.

2. Python: Closely follows SQL with 28,776 mentions, highlighting the importance of programming and data analysis skills.

3. Cloud Platforms: AWS (17,823), Azure (14,143) and GCP (6,446) show strong demand for cloud computing expertise.

4. Big Data Technologies: Spark (12,799), Snowflake (8,639) and Databricks (8,183) demonstrate the growing importance of big data processing and data management.

5. Airflow: Has 9,996 mentions, indicating strong demand for workflow automation and data pipeline management.

6. Java: Records 7,267 mentions, showing that traditional programming languages remain relevant in the job market.
Overall Insight
SQL and Python are the most in-demand skills, making them essential for data-related careers. Cloud computing, big data technologies and workflow automation are also highly valued, suggesting that combining programming and data skills with cloud expertise can improve career opportunities.

┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns

  */