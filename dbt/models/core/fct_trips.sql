
select
    t.trip_id,
    t.vendor_id,
    t.pickup_datetime,
    t.dropoff_datetime,
    cast(t.pickup_datetime as date) as pickup_date,
    t.passenger_count,
    t.trip_distance,
    t.pickup_location_id as pickup_location_key,
    t.dropoff_location_id as dropoff_location_key,
    t.payment_type,
    t.fare_amount,
    t.tip_amount,
    t.total_amount
from {{ ref('stg_yellow_taxi_trips') }} t
left join {{ ref('dim_locations') }} pickup
    on t.pickup_location_id = pickup.location_key
left join {{ ref('dim_locations') }} dropoff
    on t.dropoff_location_id = dropoff.location_key
