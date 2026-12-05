with stg_311 as (
    select
        request_id,
        format_date('%Y%m%d', cast(created_date as date)) as created_date_key_str,
        borough,
        complaint_type,
        descriptor
    from {{ ref('stg_nyc_311_dot') }}
),

dim_date as (
    select
        date_key
    from {{ ref('dim_date') }}
),

dim_location as (
    select
        location_key,
        borough
    from {{ ref('dim_location') }}
),

dim_complaint_type as (
    select
        complaint_type_key,
        complaint_type,
        descriptor
    from {{ ref('dim_complaint_type') }}
)

select
    s.request_id as service_request_id,
    d.date_key as created_date_key,
    l.location_key,
    c.complaint_type_key,
    1 as request_count
from stg_311 as s
left join dim_date as d
    on s.created_date_key_str = d.date_key
left join dim_location as l
    on s.borough = l.borough
left join dim_complaint_type as c
    on s.complaint_type = c.complaint_type
    and s.descriptor = c.descriptor