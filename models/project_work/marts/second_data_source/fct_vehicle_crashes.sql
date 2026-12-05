with stg_crashes as (
    select
        cast(collision_id as string) as crash_id,
        format_date('%Y%m%d', cast(crash_date as date)) as crash_date_key_str,
        borough
    from {{ ref('stg_nyc_vehicle_crashes') }}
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

dim_crash_details as (
    select
        crash_detail_key,
        crash_id,
        borough
    from {{ ref('dim_crash_details') }}
)

select
    s.crash_id,
    d.date_key as crash_date_key,
    l.location_key,
    cd.crash_detail_key,
    1 as crash_count
from stg_crashes as s
left join dim_date as d
    on s.crash_date_key_str = d.date_key
left join dim_location as l
    on s.borough = l.borough
left join dim_crash_details as cd
    on s.crash_id = cd.crash_id
    and coalesce(cast(s.borough as string), '') = coalesce(cast(cd.borough as string), '')