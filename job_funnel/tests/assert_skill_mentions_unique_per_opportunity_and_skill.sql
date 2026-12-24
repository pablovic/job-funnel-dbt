{{ config(severity = 'warn') }}

select opportunity_id, skill , count(*)
from {{ ref('int_opportunities__skill_mentions') }}
group by opportunity_id, skill
having count(*) > 1