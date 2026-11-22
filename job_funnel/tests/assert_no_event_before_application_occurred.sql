{{ config(severity = 'warn') }}

select a.application_event_id, b.application_id, b.applied_at, a.occurred_at 
from {{ ref('stg_job_funnel__application_events') }} as a
left join {{ ref('stg_job_funnel__applications') }} as b on a.application_id = b.application_id
where b.applied_at > a.occurred_at