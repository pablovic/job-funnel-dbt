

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