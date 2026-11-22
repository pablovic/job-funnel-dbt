{{ config(severity = 'warn') }}

select opportunity_id, comp_min , comp_max
from {{ ref('stg_job_funnel__job_details') }}
where comp_min > comp_max