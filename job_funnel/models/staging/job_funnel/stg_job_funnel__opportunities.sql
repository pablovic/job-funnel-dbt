with source as (

    select * from {{ source('job_funnel', 'opportunities') }}

),

renamed as (

    select
        id                   as opportunity_id,
        cast(vertical as text) as vertical,
        source_id,
        url,
        trim(title) as title,
        raw_text,
        lang,
        content_hash,
        cast(status as text) as opportunity_status,
        captured_at,
        expires_at,
        created_at
    from source

)

select * from renamed