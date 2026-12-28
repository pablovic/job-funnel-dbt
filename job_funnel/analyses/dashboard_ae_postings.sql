select
f.opportunity_id as id,
split_part(f.title, ' — ', 1) as role,
f.company,
to_char(f.captured_at, 'YYYY-MM-DD') as captured,
f.seniority,
case when f.opportunity_status = 'rejected_by_rules' then 'Filtered by rules'
    when f.opportunity_status = 'applied' then 'Applied'
    when f.verdict in ('yes', 'maybe') then 'Shortlisted'
    when f.verdict = 'no' then 'Passed'
    else f.opportunity_status
end as your_call,
case when d.skill is not null then 'Yes' else 'No' end as asks_dbt,
case when s.skill is not null then 'Yes' else 'No' end as asks_semantic_layer,
case when mentions_latam_brazil then 'Yes' else 'No' end as mentions_latam_brazil,
case when f.comp_usd_year_min > 0
     then '$' || round(f.comp_usd_year_min / 1000) || 'k–' || round(coalesce(f.comp_usd_year_max, f.comp_usd_year_min) / 1000) || 'k'
     else 'Not published' end as pay_usd_year,
f.url
from {{ ref('dim_postings') }} f
left join {{ ref('fct_posting_skills') }} d
    on f.opportunity_id = d.opportunity_id and d.skill = 'dbt'
left join {{ ref('fct_posting_skills') }} s
    on f.opportunity_id = s.opportunity_id and s.skill = 'Semantic layer / metrics layer'
where f.title_family = 'Analytics engineer'
order by f.captured_at desc