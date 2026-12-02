-- I need to find out how many Data Analyst job postings are available in Canada and Edmonton
SELECT COUNT(*) AS total_job_postings
FROM public.job_postings_fact
WHERE job_country = 'Canada'
    AND job_title ILIKE '%Data Analyst%'
Select COUNT(*) AS total_job_postings_in_edmonton
FROM public.job_postings_fact
WHERE job_country = 'Canada'
    AND job_title ILIKE '%Data Analyst%'
    AND job_location ILIKE '%Edmonton%';