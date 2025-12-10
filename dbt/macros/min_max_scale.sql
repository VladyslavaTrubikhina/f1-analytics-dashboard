{% macro min_max_scale(val, column_name) %}
    (
        ({{ val }} - (SELECT MIN({{ column_name }}) FROM {{ ref('train_data') }}))
        /
        (SELECT MAX({{ column_name }}) FROM {{ ref('train_data') }}) 
        -
        (SELECT MIN({{ column_name }}) FROM {{ ref('train_data') }})
    )
{% endmacro %}