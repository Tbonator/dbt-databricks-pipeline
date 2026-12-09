{{ config(materialized='ephemeral') }}

SELECT *
FROM {{ ref('stg_job_postings') }}
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_id ORDER BY searched_at DESC) = 1
