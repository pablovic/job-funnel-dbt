
with applications as (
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
    s.skill,
    count(distinct s.skill) as skill_count
    from {{ ref('fct_posting_skills') }} s
    group by s.opportunity_id, s.skill

)


select
    count(*) as captured,
    count(*) filter (where p.title_family <> 'Other (non-data)') as data_postings,
    count(*) filter (where p.opportunity_status <> 'rejected_by_rules') as surfaced,
    count(*) filter (where p.verdict in ('yes', 'maybe')) as shortlisted,
    count(a.application_id) as applied,
    count(a.screened_at) as screens,
    count(*) filter (where p.title_family = 'Analytics engineer') as ae_titles,
    count(s.skill) filter (where p.title_family <> 'Other (non-data)') as dbt_postings
from {{ ref('dim_postings') }} p
left join {{ ref('fct_applications') }} a
    on p.opportunity_id = a.opportunity_id
left join {{ ref('fct_posting_skills') }} s
    on p.opportunity_id = s.opportunity_id
    and s.skill = 'dbt'