# Introduction
📊 Dive into the data job market! Focusing on data analyst roles, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary in data analytics.

SQL queries? Check them out here: [project_sql folder](/project_sql/)

# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others' work to find optimal jobs.

Data hails from Luke Barousse's [SQL Course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.

### The questions I wanted to answer through my SQL queries were:
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:

- **SQL:** The backbone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL:** The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code:** My go-to for database management and executing SQL queries.
- **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs (`Anywhere`). This query highlights the high-paying opportunities in the field.

~~~sql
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
LEFT JOIN company_dim ON
    job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
~~~

Here's the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** Top 10 paying data analyst roles span from $184,000 to $255,829.50, indicating significant salary potential in the field.
- **Diverse Employers:** Companies like AT&T, Pinterest Job Advertisements, and SmartAsset are among those offering high salaries, showing a broad interest across different industries.
- **Job Title Variety:** There's a high diversity in job titles, from Data Analyst to Director of Data Insights and Principal Data Analyst, reflecting varied roles and specializations within data analytics.

![Top Paying Roles](Assets/1_top_paying_jobs.png)


### 2. Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

~~~sql
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON
        job_postings_fact.company_id = company_dim.company_id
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
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON 
    top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON 
    skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
~~~

Here's the breakdown of the most demanded skills for the top 10 highest-paying data analyst jobs in 2023:
- **SQL** is leading with a bold count of 8 (appearing in 100% of the roles with listed skills).
- **Python** follows closely with a bold count of 7 (88%).
- **Tableau** is also highly sought after, with a bold count of 6 (75%).
- Other skills like **R** (4), **Excel** (3), **Pandas** (3), **Snowflake** (3), **Azure** (2), **AWS** (2), and **Power BI** (2) show varying degrees of demand.

| Skill | Jobs Mentioning It | Share |
| :--- | :---: | :---: |
| SQL | 8 | 100% |
| Python | 7 | 88% |
| Tableau | 6 | 75% |
| R | 4 | 50% |
| Excel | 3 | 38% |
| Pandas | 3 | 38% |
| Snowflake | 3 | 38% |
| Azure | 2 | 25% |
| AWS | 2 | 25% |
| Power BI | 2 | 25% |

![Skills for Top Paying Jobs](Assets/2_top_paying_roles_skills.png)

### 3. In-Demand Skills for Data Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand for remote data analyst roles.

~~~sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON 
    job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON 
    skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True
GROUP BY 
    skills
ORDER BY 
    demand_count DESC
LIMIT 5;
~~~

- **Core Foundations Dominate:** Foundational tools like **SQL** and **Excel** remain the absolute baseline requirements across remote data analyst postings, followed closely by programming (**Python**) and BI visualization tools (**Tableau**, **Power BI**).

![In-Demand Skills](Assets/3_top_demanded_skills.png)

### 4. Skills Based on Salary
Exploring the average salaries associated with different skills revealed which skills are the highest paying for remote data analysts.

~~~sql
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON 
    job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON 
    skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home = True
GROUP BY 
    skills
ORDER BY 
    avg_salary DESC    
LIMIT 25;
~~~

- **Specialized & Big Data Tech Pays Premium:** Niche programming languages, big data frameworks, and cloud/engineering tools (such as PySpark, Bitbucket, Couchbase, Watson, and cloud warehouses) command the highest average salaries, reflecting strong compensation for analysts who bridge data engineering and machine learning workflows.

![Skills Based on Salary](Assets/4_top_paying_skills.png)

### 5. Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand (`demand_count > 10`) and have high average salaries, offering a strategic focus for skill development.

~~~sql
WITH skill_demand AS (    
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON 
        job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON 
        skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        job_work_from_home = True AND
        salary_year_avg IS NOT NULL
    GROUP BY 
        skills_dim.skill_id
), average_salary AS (
    SELECT
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON 
        job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON 
        skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = True
    GROUP BY 
        skills_job_dim.skill_id
)

SELECT
    skill_demand.skill_id,
    skill_demand.skills,
    demand_count,
    avg_salary
FROM
    skill_demand
INNER JOIN average_salary ON
    skill_demand.skill_id = average_salary.skill_id
WHERE
    demand_count > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;
~~~

- **High-Demand & High-Salary Sweet Spot:** Tools like **Python**, **Snowflake**, **Azure**, **AWS**, **Tableau**, and **SQL** sit right at the intersection of strong market demand and lucrative compensation, making them the most strategic skills to prioritize.

![Optimal Skills](Assets/5_optimal_skills.png)

# What I Learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

- 🧩 **Complex Query Crafting:** Mastered the art of advanced SQL, merging tables like a pro and wielding `WITH` clauses for ninja-level temp table maneuvers.
- 📊 **Data Aggregation:** Got cozy with `GROUP BY` and turned aggregate functions like `COUNT()` and `AVG()` into my data-summarizing sidekicks.
- 💡 **Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning business questions into actionable, insightful SQL queries.

# Conclusions

### Insights
From the analysis, several general insights emerged:

1. **Most In-Demand Skills:** SQL is the universal baseline requirement for data analysts, appearing in 100% of the analyzed top-paying roles and leading overall remote job demand.
2. **Specialized Skills Command Higher Salaries:** Programming with Python (paired with Pandas/NumPy) and cloud/data warehouse platforms (Snowflake, Azure, AWS) significantly elevate earning potential beyond basic reporting.
3. **Optimal Skills for Job Market Value:** Mastering the combination of **SQL**, **Python**, a modern BI tool (**Tableau** or **Power BI**), and cloud data warehousing offers the highest return on investment for aspiring data analysts.

### Closing Thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.