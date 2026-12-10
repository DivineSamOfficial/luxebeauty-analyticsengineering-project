{{
  config(
    tags = ['base', 'master_data']
    )
}}

with departments_source as (

    select * from {{ source('master_data', 'departments') }}

),

departments_columns as (

    select
        department_id,
        department_code,
        department_name,
        is_active,
        created_at,
        updated_at

    from departments_source

)

select * from departments_columns