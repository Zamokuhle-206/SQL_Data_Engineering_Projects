/*
Question: What are the most optimal skills tfor data engineers, balancing both demand and salary?
-Create a ranking column that combines the demand count and the median salary to identify the most valuable skills.
-Focus only on remote Data Engineer positions with specified annual salaries.
-Why?
    -This approach highlights skills that balance market demand and financial reward.It weights core skills appropriately, rather than letting rare, outliers skills distort the results.

*/

SELECT 
    sd.skills AS skills,
    ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary,      
    COUNT(jpf.salary_year_avg)    AS demand_count,    --I now only consider those with actual salaries listed
    ROUND(LN(COUNT(jpf.*)),1) AS ln_demand_count,    --this is too smoothen out the results
    ROUND((MEDIAN(jpf.salary_year_avg)*LN(COUNT(jpf.*)))/1_000_000,2) AS optimal_score    --I calculated the score by the product of the median_salary and the demand_count . Also cleaned it up by /1000000
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON sjd.job_id=jpf.job_id
INNER JOIN skills_dim AS sd
ON sd.skill_id=sjd.skill_id
            
WHERE 
    jpf.job_title_short='Data Engineer' AND
    jpf.job_work_from_home=True AND jpf.salary_year_avg IS NOT NULL   --Removing the Nulled-salary jobs
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*)>100
ORDER BY 
     optimal_score DESC      -- I now ordered using the scores
LIMIT 25;

/*

Here is a quick breakdown of the most optimal skills for data Engineering based on both high demand and high salaries:

Key Insights
1. Terraform: Has the highest optimal score (0.97) and the highest median salary (184,000), making it the strongest overall skill in this analysis.

2. Python: Scores 0.95, with a demand count of 1,133, highlighting its strong combination of market demand and earning potential.

3. AWS and SQL: Both score 0.91, demonstrating the value of cloud computing, database management and querying skills.

4. Airflow and Spark: Score 0.89 and 0.87 respectively, showing strong opportunities in data engineering and big data processing.

5. Kafka and Snowflake: Both score 0.82, indicating that data streaming and cloud data warehouse technologies are valuable skills.

6. Kubernetes: Offers a relatively high median salary of 150,500, but its lower demand count of 147 results in an optimal score of 0.75.
Overall Insight
Terraform, Python, AWS and SQL are the strongest skills based on the optimal scores. Combining programming, cloud computing and data engineering skills provides a promising pathway to better career opportunities and competitive salaries.


┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │          0.97 │
│ python     │      135000.0 │         1133 │             7.0 │          0.95 │
│ aws        │      137320.0 │          783 │             6.7 │          0.91 │
│ sql        │      130000.0 │         1128 │             7.0 │          0.91 │
│ airflow    │      150000.0 │          386 │             6.0 │          0.89 │
│ spark      │      140000.0 │          503 │             6.2 │          0.87 │
│ snowflake  │      135500.0 │          438 │             6.1 │          0.82 │
│ kafka      │      145000.0 │          292 │             5.7 │          0.82 │
│ azure      │      128000.0 │          475 │             6.2 │          0.79 │
│ java       │      135000.0 │          303 │             5.7 │          0.77 │
│ scala      │      137290.0 │          247 │             5.5 │          0.76 │
│ kubernetes │      150500.0 │          147 │             5.0 │          0.75 │
│ git        │      140000.0 │          208 │             5.3 │          0.75 │
│ databricks │      132750.0 │          266 │             5.6 │          0.74 │
│ redshift   │      130000.0 │          274 │             5.6 │          0.73 │
│ gcp        │      136000.0 │          196 │             5.3 │          0.72 │
│ nosql      │      134415.0 │          193 │             5.3 │          0.71 │
│ hadoop     │      135000.0 │          198 │             5.3 │          0.71 │
│ pyspark    │      140000.0 │          152 │             5.0 │           0.7 │
│ mongodb    │      135750.0 │          136 │             4.9 │          0.67 │
│ docker     │      135000.0 │          144 │             5.0 │          0.67 │
│ go         │      140000.0 │          113 │             4.7 │          0.66 │
│ r          │      134775.0 │          133 │             4.9 │          0.66 │
│ github     │      135000.0 │          127 │             4.8 │          0.65 │
│ bigquery   │      135000.0 │          123 │             4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘




*/