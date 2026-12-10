{{
  config(
    tags = ['base', 'master_data']
    )
}}

with cost_centers_source as (

    select * from {{ source('master_data', 'cost_centers') }}

),

cost_centers_columns     as (

    select
        cost_center_id,
        cost_center_code,
        cost_center_name,
        cost_center_type,
        business_unit_id,
        warehouse_id,
        department_id,
        parent_cost_center_id,
        is_active,
        created_at,
        updated_at

    from cost_centers_source

)

select * from cost_centers_columns