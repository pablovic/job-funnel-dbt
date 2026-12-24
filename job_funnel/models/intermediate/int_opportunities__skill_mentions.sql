{{ config(materialized='table') }}

with opportunities as (
select 
*
 from {{ ref('stg_job_funnel__opportunities') }}
where vertical = 'job'

), postings as (
select
*,
lower(coalesce(raw_text, '')) as opportunity_text

from opportunities
), rules as (
select * from {{ ref('skill_patterns') }}

), matched as (
select 
p.opportunity_id,
r.skill,
r.area
from postings p
join rules r on p.opportunity_text ~ r.pattern


)

select 
opportunity_id,
skill,
area
from matched
