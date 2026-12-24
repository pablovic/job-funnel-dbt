with opportunities as (
select 
opportunity_id,
lang

 from {{ ref('stg_job_funnel__opportunities') }}
where vertical = 'job'

), details as (
select 
opportunity_id,
comp_currency,
geo_scope,
geo_quote

 from {{ ref('stg_job_funnel__job_details') }}

), rules as (
select 
p.opportunity_id,
p.lang,
d.comp_currency,
d.geo_scope,
d.geo_quote,
case when d.comp_currency = 'BRL' then 'brazil_local'
     when d.geo_scope = 'us' then 'us_rate'
     when d.geo_scope = 'global' then 'global'
     when d.geo_scope in ('latam', 'mexico') and d.comp_currency = 'USD' then 'latam_rate'
     when d.geo_scope = 'latam' and d.geo_quote ~* '^remote:? brazil$' and p.lang = 'pt' then 'brazil_local'
    when d.geo_scope = 'latam' and d.geo_quote ~* '^remote:? brazil$' then 'unknown'
     when d.geo_scope in ('latam', 'mexico') then 'latam_rate'
     when d.geo_scope = 'unknown' then 'unknown'
     else 'other_country' end as pay_market
from opportunities p
join details d on p.opportunity_id = d.opportunity_id


)

select 
*
from rules