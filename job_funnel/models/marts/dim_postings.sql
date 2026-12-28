with opportunities as (
select * from {{ ref('stg_job_funnel__opportunities') }}
where vertical = 'job'

), postings as (

select
o.opportunity_id,
o.title,
o.url,
o.lang,
o.opportunity_status,
o.captured_at,
f.title_role,
f.title_family,
m.pay_market,
d.seniority,
d.remote,
case when d.comp_usd_year_min > d.comp_usd_year_max then null else d.comp_usd_year_min end as comp_usd_year_min,
case when d.comp_usd_year_min > d.comp_usd_year_max then null else d.comp_usd_year_max end as comp_usd_year_max,
l.verdict,
split_part(o.title, ' — ', 2) as company,
lower(coalesce(o.raw_text, '')) ~ 'latam|latin america|brazil|brasil' as mentions_latam_brazil
from opportunities o
left join {{ ref('int_opportunities__title_family') }} f
    on o.opportunity_id = f.opportunity_id
left join {{ ref('int_opportunities__pay_market') }} m
    on o.opportunity_id = m.opportunity_id
left join {{ ref('stg_job_funnel__job_details') }} d
    on o.opportunity_id = d.opportunity_id
left join {{ ref('stg_job_funnel__labels') }} l
    on o.opportunity_id = l.opportunity_id

)

select * from postings