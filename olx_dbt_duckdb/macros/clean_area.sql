{% macro clean_area(area_column) %}
    {#-
        Extracts a numeric value from a string field that includes units (e.g., '65m²').
        - Args:
            - area_column (string): The name of the column containing the area string.
        - Returns: A numeric area value or NULL.
    -#}
    try_cast(
        regexp_replace({{ area_column }}, '[^0-9]', '', 'g') as numeric
    )
{% endmacro %}

