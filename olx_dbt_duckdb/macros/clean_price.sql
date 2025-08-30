{% macro clean_price(price_column, negotiable_string='to be defined') %}
    {#-
        Cleans a stringified currency column and converts it to a decimal.
        - Args:
            - price_column (string): The name of the column containing the messy price string.
            - negotiable_string (string): The string that indicates the price is not a number (e.g., 'to be defined').
        - Returns: A numeric price or NULL.
    -#}
    case
        when lower(trim({{ price_column }})) = lower('{{ negotiable_string }}') then null
        when {{ price_column }} is null then null
        else
            -- FIX: Replaced try_to_decimal with the cross-compatible try_cast for DuckDB
            try_cast(
                regexp_replace({{ price_column }}, '[^0-9]', '', 'g') as decimal(18, 2)
            )
    end
{% endmacro %}

{% macro is_negotiable_price(price_column, negotiable_string) %}
    {#-
        Creates a boolean flag based on whether a price column contains a specific string.
        - Args:
            - price_column (string): The name of the column containing the price string.
            - negotiable_string (string): The string to check for (e.g., 'To be defined').
        - Returns: TRUE if the string matches, FALSE otherwise.
    -#}
    case
        when lower(trim({{ price_column }})) = lower('{{ negotiable_string }}') then true
        else false
    end
{% endmacro %}

