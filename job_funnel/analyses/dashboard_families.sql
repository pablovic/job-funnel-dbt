
with base as (
select
f.opportunity_id,
f.title_family,
count(distinct f.opportunity_id) as postings,
count(distinct f.opportunity_id) filter (where f.opportunity_status not in ('rejected_by_rules')) as surfaced,
count(distinct f.opportunity_id) filter (where f.verdict in ('yes', 'maybe')) as shortlisted

from {{ ref('dim_postings') }} f
group by 1,2
), applications as (
    select
    a.opportunity_id,
    count(distinct a.application_id) filter (where a.applied_at is not null) as applied,
    count(distinct a.application_id) filter (where a.screened_at is not null) as screens,
    count(distinct a.application_id) filter (where a.rejected_at is not null) as rejected,
    count(distinct a.application_id) filter (where a.ghosted_at is not null) as ghosted
    from {{ ref('fct_applications') }} a
    group by a.opportunity_id
), skills as (
    select
    s.opportunity_id,
    count(distinct s.skill) filter (where s.skill = 'dbt') as skills_dbt
    from {{ ref('fct_posting_skills') }} s
    group by s.opportunity_id
)

select
f.title_family,
sum(f.postings) as postings,
sum(f.surfaced) as surfaced,
sum(f.shortlisted) as shortlisted,
sum(a.applied) as applied,
sum(a.screens) as screens,
sum(a.rejected) as rejected,
sum(a.ghosted) as ghosted,
sum(s.skills_dbt) as dbt_n
from base f
left join applications a on f.opportunity_id = a.opportunity_id
left join skills s on f.opportunity_id = s.opportunity_id
group by 1