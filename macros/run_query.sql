{% macro run_query_in_bq(schema, table_name) %}
 {% set query %}
    select * from {{ schema }}.{{ table_name }} limit 1000
 {% endset %}
--  {{ log('Running select query on' ~ schema ~ '.' ~ table ~ 'table...') }}
 {% do run_query_in_bq(query) %}
--  {{ log('Query executed successfully!') }}
{% endmacro %}