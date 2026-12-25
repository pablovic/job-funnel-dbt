select
    opportunity_id,
    skill,
    area
from {{ ref('int_opportunities__skill_mentions') }}
