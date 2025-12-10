{% macro iso_duration_to_millis(column_name) %}
    CASE 
        WHEN {{ column_name }} IS NOT NULL AND {{ column_name }} != '' THEN 
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE({{ column_name }}, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 1), '') AS INT) * 60000
            +
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE({{ column_name }}, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 2), '') AS DOUBLE) * 1000
        ELSE NULL
    END
{% endmacro %}
