# Exploratory Data Analysis with SQL: JOB MARKET ANALYSIS

![Overview P1](../pictures/Data%20Insights%20Pipeline%20Infographic.png)

An SQL based project for analysing the **Data engineer** job market using real worls job posting data.In this project I show my ability to write production-quality analytical SQL, design efficient queries, and turn business questions into data-driven insights.
## 🧾Executive Summary

- ✅**Project scope** : Built 3 analytical queries that answer they the key questions about the data engineer job market.
- ✅**Data modelling**: Used a multi-table joins across fact and dimension tables to extract insight
- ✅ **Analytics**: Applied aggregations,filtering and sorting to find the top skills by demand,salary and overall value.
- ✅**Outcomes**: Delivered actionable insights on SQL?Python dominance, cloud trends and salary patterns.

Please take a few minutes of your time to review these:

1.[ 01_top_demanded_skills.sql](01_top_demanded_skills.sql) - Analysis of top demanded skills with multi-table joins

2.[ 02_top_paying_skills.sql](02_top_paying_skills.sql) - Analysis of top salaries with aggregations

3.[ 03_optimal_skills.sql](03_optimal_skills.sql) - Combined demand/salary optimization query

## 🧩Problem & Context
Questions need to be answersred by Job market analysts are:

- 🎯**Most in-demand**: wwhich skills are most in-demand for data engineers?
- 💰**Top paying**: Which skills are the highest paid skills?
- ⚖️**Optimal skills**: hwich skills are the most optimal in relation to both the demand and salary.

The project analyzes a data warehouse built using a star schema design.

![data warehouse photo](../pictures/Star%20schema%20photo.png)

  - **Fact Table**: `job_postings_fact` - Central table containing job posting details(jobtitle,location,salary,dates etc.)
  - **Dimension Tables**:
    - `company_dim` - Comapny information linked to job postings
    - `skills_dim` - Skills catalog with skills names and types
  - **Bridge Table**: `skills_job_dim` - Resolves the many-to-many relationships between job postings and skills
By querying across these interconnected tables, I extracted insights about skill demand, salary patterns, and optimal skill combinations for data engineering roles.
## 🧰Tech Stack
  - 🐤**Query engine**: DuckDB for fast OLAP-style analytical queries.
  - 🧮**Language**: SQL (ANSI-style with analytical functions)
  - 📊**Data Model**: Star schema with fact+dimension+bridge tables.
  - 🛠️**Development**: VS Code for SQL editing + Terminal for DuckDB CLI
  - 📦**Version Control**: Git/GitHub for versioned SQL scripts.

## 📂 Repository Structure
  1_EDA/
├── 01_top_demanded_skills.sql    # Demand analysis query
├── 02_top_paying_skills.sql      # Salary analysis query
├── 03_optimal_skills.sql         # Combined demand/salary optimization
└── README.md                     # You are here
## 🏗 Analysis Overview 
### Query structure
1. [Top demanded skills](01_top_demanded_skills.sql) - Finds the the top 10 most demanded skills for remote Data Engineering roles.
2. [Top paying skills](02_top_paying_skills.sql) - Analyzes the 25 highest-paying skills with salary and demand metrics.
3. [Optimal skills](03_optimal_skills.sql) - Calculates an optimal score using natural log of demand combined with median salary to identify the most valuable skills to learn.

### Key Insights
  - 🧠**Core languages**: SQL anad Pythoneach appear in ~29,000 job postings, making them the most demanded skills
  - **☁️Cloud** platforms: AWS AWS and Azure are crirtical for morden data engineering roles.
  - **🧱infra & tooling**: Kubernetes,Docker and Terraform are associated with premium salaries
  - 🔥 **Big data tools**: Apache Spark shows striong demand with competitive compensation
## 💻 SQL skills demonstrated

### Query Design & Optimization

   - **Complex Joins**: Multi-table `INNER JOIN`  operations across `job_posting_fact`,`skills_job_dim` and `skills_dim`
   - Aggregations: `COUNT()`,`MEDIAN()`,`ROUND()` for statistical analysis
   - Filtering: Boolean logic with WHERE clauses and multiple conditions(`job_title_short`,`job_work_from_home`,`salary_year_avg IS NOT NULL`)
   - **Sorting & limiting**: `ORDER BY` with `DESC` and `LIMIT` for top_N analysis

### Data analysis Techniques
  - **Grouping**: `GROUP BY` for categorial analysis by skill
  - **Mathematical Functions**: `LN()` for natural logarith transformation to normalise demand metrics
  - **Calculated metrics**: Derived optimal score log-transformed demand with median salary
  - **HAVING Clause**: Filtering aggregated results(`skills with >=100 postings`)
  - **NULL handling**: Proper filtering of incomplete records (`salary_year_avg IS NOT NULL`)

