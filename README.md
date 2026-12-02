# Job Market Analysis

## Why I did this

I'm a recent CS grad looking for a data analyst job in Canada, and I kept running into the same problem: I had no idea where to put my effort. Should I learn more SQL? Pick up Python? Go deeper on Power BI? Every job posting asks for a different mix of stuff, and I didn't want to guess.

So I figured, I'm trying to get a job that works with data, so why not use data to answer the question? That's this project. I used SQL and Power BI to look at the Canadian data analyst market and see what skills actually come up, what the roles pay, and where the jobs are, so I know where my time is best spent.

## Where the data came from

I used a job postings dataset that I found here: [Google Drive folder](https://drive.google.com/drive/folders/1wz0WahI8JAzXjpPlANSDDlQcbtU5lLiy). It covers job postings from 2023 up to October 2026, so it's pretty recent. It comes as 4 CSV files:

- `company_dim`: the companies
- `skills_dim`: the skills
- `job_postings_fact`: the actual job postings
- `skills_job_dim`: which skills go with which job

## What I did

**1. Built the tables.** I turned the 4 CSVs into PostgreSQL tables with `create_database/create_tables.sql`. The postings table points to the companies, and the skills table points to both jobs and skills, so I set up primary and foreign keys to keep that connected.

```sql
CREATE TABLE public.company_dim (
    company_id INT PRIMARY KEY,
    name TEXT,
    link TEXT,
    link_google TEXT,
    thumbnail TEXT
);

CREATE TABLE public.skills_dim (
    skill_id INT PRIMARY KEY,
    skills TEXT,
    type TEXT
);

CREATE TABLE public.job_postings_fact (
    job_id INT PRIMARY KEY,
    company_id INT,
    job_title_short VARCHAR(255),
    job_title TEXT,
    job_location TEXT,
    job_via TEXT,
    job_schedule_type TEXT,
    job_work_from_home BOOLEAN,
    search_location TEXT,
    job_posted_date TIMESTAMP,
    job_no_degree_mention BOOLEAN,
    job_health_insurance BOOLEAN,
    job_country TEXT,
    salary_rate TEXT,
    salary_year_avg NUMERIC,
    salary_hour_avg NUMERIC,
    FOREIGN KEY (company_id) REFERENCES public.company_dim (company_id)
);

CREATE TABLE public.skills_job_dim (
    job_id INT,
    skill_id INT,
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES public.job_postings_fact (job_id),
    FOREIGN KEY (skill_id) REFERENCES public.skills_dim (skill_id)
);

ALTER TABLE public.company_dim OWNER TO postgres;
ALTER TABLE public.skills_dim OWNER TO postgres;
ALTER TABLE public.job_postings_fact OWNER TO postgres;
ALTER TABLE public.skills_job_dim OWNER TO postgres;

CREATE INDEX idx_company_id ON public.job_postings_fact (company_id);
CREATE INDEX idx_skill_id ON public.skills_job_dim (skill_id);
CREATE INDEX idx_job_id ON public.skills_job_dim (job_id);
```

**2. Loaded the data.** Then I filled the tables from the CSVs with `create_database/load_data.sql`. The order matters here: the tables that other tables point to (companies, skills) have to go in first, or the foreign keys complain.

```sql
COPY company_dim
FROM 'C:\path\to\Job_Market_Analysis\csv\company_dim.csv' WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8'
);
COPY skills_dim
FROM 'C:\path\to\Job_Market_Analysis\csv\skills_dim.csv' WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8'
);
COPY job_postings_fact
FROM 'C:\path\to\Job_Market_Analysis\csv\job_postings_fact.csv' WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8'
);
COPY skills_job_dim
FROM 'C:\path\to\Job_Market_Analysis\csv\skills_job_dim.csv' WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8'
);
```

(Swap `C:\path\to\...` for wherever your `csv` folder is.)

## Where I got stuck

Loading the data took longer than I expected, and I ran into a few things along the way:

- I started with `\copy` and it just wouldn't work in VS Code. Turns out `\copy` only works in the `psql` terminal. Switching to plain `COPY` fixed it.
- I kept getting a "duplicate key value violates unique constraint" error. I had re-run the load after a failed attempt, so some of the rows were already in the table. I cleared the tables with `TRUNCATE` and loaded everything again, and it went through.
- `COPY` also had trouble reading my files from the OneDrive folder, because the Postgres service reads the file, not me. Putting the CSVs in a simpler folder sorted that out.

## What I found

_Coming soon. I'll add the main results here once the analysis and dashboard are done._

## What's next

- Write the SQL queries for the analysis (top skills, salaries, locations)
- Build the Power BI dashboard
- Add screenshots and my takeaways here
