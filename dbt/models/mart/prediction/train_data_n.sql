SELECT
    ROW_NUMBER() OVER() as train_id,
    {{ min_max_scale('compound_num', 'compound_num') }} AS compound_num_n,
    compound_num,
    {{ min_max_scale('air_temp', 'air_temp') }} AS air_temp_num_n,
    air_temp,
    {{ min_max_scale('track_temp', 'track_temp') }} AS track_temp_num_n,
    track_temp,
    {{ min_max_scale('humidity', 'humidity') }} AS humidity_num_n,
    humidity,
    pit_stops_count
FROM {{ ref('train_data') }}
