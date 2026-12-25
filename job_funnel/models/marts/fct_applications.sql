with events as (

    select 
    application_id,
    min(occurred_at) filter (where stage = 'ack') as acknowledged_at,
    min(occurred_at) filter (where stage in ('screening','technical','onsite','offer')) as screened_at,
    min(occurred_at) filter (where stage = 'rejected') as rejected_at,
    min(occurred_at) filter (where stage = 'ghosted') as ghosted_at,
    min(occurred_at) filter (where stage = 'withdrawn') as withdrawn_at,
    min(occurred_at) filter (where stage in ('screening','technical','onsite','offer','rejected')) as first_response_at
    
     from {{ ref('stg_job_funnel__application_events') }}
     group by application_id

),

fct_applications as (

    select
        a.application_id,
        a.opportunity_id,
        a.applied_at,
        a.cv_variant,
        a.channel,
        e.acknowledged_at,
        e.screened_at,
        e.rejected_at,
        e.ghosted_at,
        e.withdrawn_at,
        e.first_response_at
       
    from {{ ref('stg_job_funnel__applications') }} a
    left join events e on a.application_id = e.application_id
    

)

select * from fct_applications   