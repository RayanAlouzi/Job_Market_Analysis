COPY company_dim
FROM 'C:\Users\rayan\OneDrive\Desktop\Job_Market_Analysis\csv\company_dim.csv' WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        ENCODING 'UTF8'
    );
COPY skills_dim
FROM 'C:\Users\rayan\OneDrive\Desktop\Job_Market_Analysis\csv\skills_dim.csv' WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        ENCODING 'UTF8'
    );
COPY job_postings_fact
FROM 'C:\Users\rayan\OneDrive\Desktop\Job_Market_Analysis\csv\job_postings_fact.csv' WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        ENCODING 'UTF8'
    );
COPY skills_job_dim
FROM 'C:\Users\rayan\OneDrive\Desktop\Job_Market_Analysis\csv\skills_job_dim.csv' WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        ENCODING 'UTF8'
    );