/* 
Question: What are the highest-paying skills for data engineers?
-Calculate the median salary for each skill required in data engineering positions
-focus on remote poistions with specified salaries
-Include skill frequency to identify both salary and demand
-Why? Helps identify which skills command the highest compensation while aslo showing how common those skills are, providing a more completee picture for skill develpoment priorities

*/


SELECT 
    sd.skills AS skills,
    COUNT(jpf.*) AS demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary         
            
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON sjd.job_id=jpf.job_id
INNER JOIN skills_dim AS sd
ON sd.skill_id=sjd.skill_id
            
WHERE 
    jpf.job_title_short='Data Engineer' AND
    jpf.job_work_from_home=True
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*)>100
ORDER BY 
     median_salary DESC
LIMIT 25;

/*

Here is a breakdown of the top paying skills in Data engineering: 

Key Insights
1. Rust: Has the highest median salary of 210,000, despite relatively low demand (232), suggesting strong earning potential for specialised skills.

2. Airflow: Has the highest demand count of 9,996, with a median salary of 150,000, making it the most frequently requested skill.

3. Terraform: Offers a strong combination of demand (3,248) and salary (184,000), making it a valuable skill in the job market.

4. Kubernetes: Has high demand (4,202) and a median salary of 150,500, highlighting the importance of cloud and infrastructure skills.

5. Golang and Spring: Both offer attractive median salaries of 184,000 and 175,500 respectively, showing the value of backend development skills.

6. Specialised Technologies: Neo4j, GDPR and GraphQL also offer competitive median salaries, demonstrating the value of specialised technical knowledge.
Overall Insight
High demand does not always mean higher salaries. Specialised skills such as Rust can offer higher earnings, while technologies like Airflow and Kubernetes provide more frequent job-market opportunities.

┌────────────┬──────────────┬───────────────┐
│   skills   │ demand_count │ median_salary │
│  varchar   │    int64     │    double     │
├────────────┼──────────────┼───────────────┤
│ rust       │          232 │      210000.0 │
│ terraform  │         3248 │      184000.0 │
│ golang     │          912 │      184000.0 │
│ spring     │          364 │      175500.0 │
│ neo4j      │          277 │      170000.0 │
│ gdpr       │          582 │      169616.0 │
│ zoom       │          127 │      168438.0 │
│ graphql    │          445 │      167500.0 │
│ mongo      │          265 │      162250.0 │
│ fastapi    │          204 │      157500.0 │
│ django     │          265 │      155000.0 │
│ bitbucket  │          478 │      155000.0 │
│ crystal    │          129 │      154224.0 │
│ c          │          444 │      151500.0 │
│ atlassian  │          249 │      151500.0 │
│ typescript │          388 │      151000.0 │
│ kubernetes │         4202 │      150500.0 │
│ ruby       │          736 │      150000.0 │
│ css        │          262 │      150000.0 │
│ airflow    │         9996 │      150000.0 │
│ node       │          179 │      150000.0 │
│ redis      │          605 │      149000.0 │
│ vmware     │          136 │      148798.0 │
│ ansible    │          475 │      148798.0 │
│ jupyter    │          400 │      147500.0 │
└────────────┴──────────────┴───────────────┘
  25 rows                         3 columns

*/