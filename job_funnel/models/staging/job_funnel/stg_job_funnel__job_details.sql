with source as (

    select * from {{ source('job_funnel', 'job_details') }}

),

renamed as (

    select
        opportunity_id,
        cast(seniority as text) as seniority,
        cast(remote as text) as remote,
        company_id,
        comp_min,
        comp_max,
        comp_currency,
        comp_period,
        comp_usd_year_min,
        comp_usd_year_max,
        comp_published as is_comp_published,
        asks_instrumentation as asks_instrumentation,
        asks_dbt as asks_dbt,
        tech_tags,
        domain_tags,
        extraction,
        extraction ->> 'geo_scope' as geo_scope,
        extraction ->> 'geo_quote' as geo_quote
    from source

)

select * from renamed