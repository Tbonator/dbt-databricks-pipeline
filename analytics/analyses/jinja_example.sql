{% set roles = dbt_utils.get_column_values(
    table=ref('stg_job_postings'),
    column='search_term',
    where='search_term IS NOT NULL',
    default=[]
) -%}

{% for role in roles -%}
SELECT
    search_term,
    '{{ slugify(role) | replace("'", "''") }}' AS role_slug,
    COUNT(*) AS postings
FROM {{ ref('stg_job_postings') }}
WHERE search_term = '{{ role | replace("'", "''") }}'
GROUP BY search_term
{% if not loop.last %}UNION ALL
{% endif %}
{% else -%}
SELECT
    search_term,
    CAST(NULL AS STRING) AS role_slug,
    COUNT(*) AS postings
FROM {{ ref('stg_job_postings') }}
WHERE FALSE
GROUP BY search_term
{% endfor -%}
ORDER BY postings DESC
