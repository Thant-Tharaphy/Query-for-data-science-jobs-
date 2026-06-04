create table data_science_jobs (
    job_id INT PRIMARY KEY,
    job_title text,
    company_name text,
    post_date date 
);


insert into data_science_jobs 
(job_id, job_title, company_name, post_date) 
values
(1, 'Data Scientist', 'TechCorp', '2024-01-15'),
(2, 'Machine Learning Engineer', 'InnovateAI', '2024-02-20'),
(3, 'Data Analyst', 'DataSolutions', '2024-03-10');

select * from data_science_jobs;

alter TABLE data_science_jobs
add column remote boolean;

alter TABLE data_science_jobs
rename column post_date to post_on;

alter TABLE data_science_jobs
alter column remote set default false;


insert INTO data_science_jobs 
(job_id, job_title, company_name, post_on)
values
(4, 'AI Researcher', 'FutureTech', '2024-04-05');

alter TABLE data_science_jobs
drop column company_name;



Update data_science_jobs
set remote = True
where job_id = 2;   

Drop table data_science_jobs;