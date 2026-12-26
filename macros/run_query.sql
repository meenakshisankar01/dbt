{% macro run_query_in_bq(schema, table_name) %}

    {% set query %}
        SELECT *
        FROM {{ schema }}.{{ table_name }}
        LIMIT 1000
    {% endset %}

    {{ log('Executing query: ' ~ query, info=True) }}

    {% if execute %}

        {% set results = run_query(query) %}

        {% if results is not none %}

            {{ log('Query executed successfully!', info=True) }}

            {{ log('Rows returned: ' ~ (results.rows | length), info=True) }}

        {% endif %}

    {% endif %}

{% endmacro %}