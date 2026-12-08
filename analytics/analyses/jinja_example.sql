{% set roles = ['data analyst', 'data engineer', 'data scientist'] -%}

{% for role in roles -%}

    SELECT
        search_term,
        COUNT(*) AS postings
    FROM {{ ref('stg_job_postings') }}
    WHERE search_term = '{{ role | title }}'
    GROUP BY search_term

    {% if not loop.last %}
        UNION ALL
    {% endif %}

{% endfor %}

ORDER BY postings DESC