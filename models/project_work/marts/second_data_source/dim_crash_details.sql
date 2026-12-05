with source_crashes as (
    select distinct
        cast(collision_id as string) as crash_id,
        borough
    from {{ ref('stg_nyc_vehicle_crashes') }}
    where collision_id is not null
)

select
    to_hex(md5(concat(
        coalesce(crash_id, ''),
        '|',
        coalesce(cast(borough as string), '')
    ))) as crash_detail_key,
    crash_id,
    borough
from source_crashes