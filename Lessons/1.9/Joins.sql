SELECT 
job_id,
job_title_short,
cd.company_id,
cd.name ,
job_location
FROM 

job_postings_fact as jpf
left join company_dim as cd 
on jpf.company_id=cd.company_id
LIMIT 10;





SELECT * FROM skills_job_dim
LIMIT 10;


SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
LIMIT 10;

WITH top_ten_company AS (
SELECT company_id,COUNT(*) FROM job_postings_fact where job_country='United States' GROUP BY 1 ORDER BY 2 DESC LIMIT 10)
SELECT cd.name,top_ten_company.* FROM company_dim as cd 
INNER JOIN top_ten_company ON top_ten_company.company_id=cd.company_id

 ;



SELECT * FROM job_postings_fact LIMIT 10;








