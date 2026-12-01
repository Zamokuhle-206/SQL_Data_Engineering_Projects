SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
FROM
    job_postings_fact
LIMIT 
    10;

SELECT
    company_id
FROM
    company_dim
LIMIT 
    10;

    SELECT  *
    FROM information_schema.tables
    LIMIT 20

    SELECT 
        jpf.job_title_short,
        cd.company_id,
        cd.name AS company_name,
        jpf.job_location
    FROM
        job_postings_fact AS jpf
    RIGHT JOIN company_dim AS cd 
    ON jpf.company_id=cd.company_id;

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.job_id
    

FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id=sd.skill_id


EXPLAIN
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
    

FROM job_postings_fact AS jpf
FULL JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
FULL JOIN skills_dim AS sd
ON sjd.skill_id=sd.skill_id
LIMIT 10;

EXPLAIN ANALYZE
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
    

FROM job_postings_fact AS jpf
FULL JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
FULL JOIN skills_dim AS sd
ON sjd.skill_id=sd.skill_id
LIMIT 10;