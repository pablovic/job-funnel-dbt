with source as (

    select * from {{ source('job_funnel', 'applications') }}

),

renamed as (

    select
        id as application_id,
        opportunity_id,
        applied_at,
        cast(cv_variant as text) as cv_variant,
        channel,
        referral as is_referral
        
    from source

)

select * from renamed