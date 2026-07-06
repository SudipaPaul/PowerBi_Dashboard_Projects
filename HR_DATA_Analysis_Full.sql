-- =========================================
-- HR Attrition & Demographics Analysis
-- =========================================

-- 1. Overall Attrition Rate
SELECT 
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS overall_attrition_rate
FROM hr_data;

-- 2. Attrition by Age Band
SELECT 
    cf_age_band,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY cf_age_band
ORDER BY attrition_rate DESC;

-- 3. Attrition by Department
SELECT 
    department,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY department
ORDER BY attrition_rate DESC;

-- 4. Overtime vs Attrition
SELECT 
    over_time,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY over_time;

-- =========================================
-- Employee Demographics
-- =========================================

-- 5. Gender Distribution
SELECT 
    gender,
    COUNT(*) AS total_employees,
    ROUND(COUNT(*)::float / (SELECT COUNT(*) FROM hr_data) * 100, 2) AS percentage
FROM hr_data
GROUP BY gender;

-- 6. Attrition by Education Field
SELECT 
    education_field,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY education_field
ORDER BY attrition_rate DESC;

-- 7. Attrition by Education Level
SELECT 
    education,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY education
ORDER BY attrition_rate DESC;

-- =========================================
-- Performance & Satisfaction
-- =========================================

-- 8. Performance Rating vs Attrition
SELECT 
    performance_rating,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY performance_rating
ORDER BY performance_rating;

-- 9. Environment Satisfaction vs Attrition
SELECT 
    environment_satisfaction,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY environment_satisfaction
ORDER BY environment_satisfaction;

-- 10. Job Satisfaction vs Attrition
SELECT 
    job_satisfaction,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY job_satisfaction
ORDER BY job_satisfaction;

-- 11. Relationship Satisfaction vs Attrition
SELECT 
    relationship_satisfaction,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY relationship_satisfaction
ORDER BY relationship_satisfaction;
-- =========================================
-- Work-Life Balance & Tenure
-- =========================================

-- 12. Work-Life Balance vs Years at Company
SELECT 
    work_life_balance,
    AVG(years_at_company) AS avg_years_at_company
FROM hr_data
GROUP BY work_life_balance
ORDER BY work_life_balance;

-- 13. Total Working Years vs Attrition
SELECT 
    total_working_years,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY total_working_years
ORDER BY total_working_years;

-- =========================================
-- Promotion & Career Development
-- =========================================
-- 14. Years at Company vs Promotions (Years Since Last Promotion)
SELECT 
    years_at_company,
    AVG(years_since_last_promotion) AS avg_years_since_promotion
FROM hr_data
GROUP BY years_at_company
ORDER BY years_at_company;

-- 15. Years in Current Role vs Attrition
SELECT 
    years_in_current_role,
    COUNT(*) FILTER (WHERE cf_attrition_label = 'Ex-Employees')::float 
        / COUNT(*) * 100 AS attrition_rate
FROM hr_data
GROUP BY years_in_current_role
ORDER BY years_in_current_role;

-- =========================================
-- Performance vs Education
-- =========================================
-- 16. Education Level vs Performance Rating
SELECT 
    education,
    AVG(performance_rating) AS avg_performance_rating,
    AVG(job_satisfaction) AS avg_job_satisfaction
FROM hr_data
GROUP BY education
ORDER BY education;

-- 17. Education Level vs Number of Companies Worked
SELECT 
    education,
    AVG(num_companies_worked) AS avg_companies_worked
FROM hr_data
GROUP BY education
ORDER BY education;
