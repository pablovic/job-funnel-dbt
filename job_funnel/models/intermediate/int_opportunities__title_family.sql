with base as (
select opportunity_id, vertical, opportunity_status, title from {{ ref('stg_job_funnel__opportunities') }}


)