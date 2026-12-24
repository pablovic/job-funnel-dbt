

-- tests/assert_every_opportunity_has_pay_market_type.sql
select o.opportunity_id
from {{ ref('stg_job_funnel__opportunities') }} o
left join {{ ref('int_opportunities__pay_market') }} p
    on o.opportunity_id = p.opportunity_id
where p.opportunity_id is null
and o.vertical = 'job'
