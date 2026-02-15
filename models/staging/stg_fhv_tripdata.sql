with source as (
    select * from {{ source('raw', 'fhv_tripdata') }}
),

renamed as (
-- identifiers
    SELECT
    dispatching_base_num,
    cast(pulocationid as integer) as pickup_location_id,
    cast(dolocationid as integer) as dropoff_location_id,

    -- timestamps
    cast(pickup_datetime as timestamp) as pickup_datetime,
    cast(dropoff_datetime as timestamp) as dropoff_datetime,

    -- trip info
    sr_flag,
    affiliated_base_number

    from source
    -- Filter out records with null vendor_id (data quality requirement)
    where dispatching_base_num IS NOT NULL
)

select * from renamed
