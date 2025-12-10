{% macro calculate_distance(test_record, train_record) %}
    SQRT(
        POWER({{ test_record }}.compound_num_n - {{ train_record }}.compound_num_n, 2) +
        POWER({{ test_record }}.air_temp_num_n - {{ train_record }}.air_temp_num_n, 2) +
        POWER({{ test_record }}.track_temp_num_n - {{ train_record }}.track_temp_num_n, 2) +
        POWER({{ test_record }}.humidity_num_n - {{ train_record }}.humidity_num_n, 2)
    )
{% endmacro %}