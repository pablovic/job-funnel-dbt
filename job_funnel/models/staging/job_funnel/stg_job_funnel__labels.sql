with source as (

    select * from {{ source('job_funnel', 'labels') }}

),

renamed as (

    select
        id as label_id,
        opportunity_id,
        cast(verdict as text) as verdict,
        reason_code,
        note,
        labeled_at
    from source

)

select * from renamed