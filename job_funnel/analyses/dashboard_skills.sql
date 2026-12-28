select
a.skill,
a.area,
count(a.*) filter (where p.title_family  <> 'Other (non-data)') as data_n,
count(a.*) filter (where p.title_family  = 'Analytics engineer') as ae_n,
count(a.*) filter (where p.title_family  in ('Data / business analyst', 'BI', 'Product / growth analyst')) as analyst_n
from {{ ref('fct_posting_skills') }} a
left join {{ ref('dim_postings') }} p
    on a.opportunity_id = p.opportunity_id 
group by 1,2