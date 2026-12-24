with opportunities as (
select * from {{ ref('stg_job_funnel__opportunities') }}
where vertical = 'job'

), posting as (
select
*,
split_part(lower(title), ' — ', 1) as title_role
from opportunities
), rules as (
select * from {{ ref('title_family_rules') }}

), matched as (
select 
p.opportunity_id, p.title, p.title_role,
r.family,
row_number() over (partition by p.opportunity_id order by r.priority) as rn
from posting p
join rules r on p.title_role ~ r.pattern


)

select 
opportunity_id,
title,
title_role,
family as title_family
from matched
where rn = 1