with model_data as (
    select * from {{ ref('my_first_dbt_model') }}
)

select count(*) valid_ids from model_data where id is not null