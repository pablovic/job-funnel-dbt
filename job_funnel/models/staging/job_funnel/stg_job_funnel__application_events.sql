with source as (

    select * from {{ source('job_funnel', 'application_events') }}

),

renamed as (

    select
        id as application_event_id,
        application_id,
        cast(stage as text) as stage,
        occurred_at
        
    from source

)

select * from renamed   