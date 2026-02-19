 SELECT 
 sd.skills as Skill,
COUNT(jbf.*) as demand_count,
round(median(jbf.salary_year_avg),0) as median_yearly_salary
 --jbf.job_id,
--  jbf.job_title_short,
-- sjd.skill_id, 
--  sd.skills
 FROM
  job_postings_fact as jbf
   inner join
   skills_job_dim sjd 
   on 
   jbf.job_id=sjd.job_id 
   inner join 
   skills_dim sd 
    on 
   sd.skill_id=sjd.skill_id
  where 
jbf.job_title_short='Data Engineer'
and 
job_work_from_home =true
GROUP BY  sd.skills  
having COUNT(jbf.*)>100
ORDER BY round(median(jbf.salary_year_avg),0) DESC
LIMIT 25
  ;
