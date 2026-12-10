{{
  config(
    tags = ['base', 'sales']
    )
}}

with source as (

    select * from {{ source('sales', 'order_status_history') }}

),

renamed as (

    select
        order_status_history_id,
        order_id,
        from_status,
        to_status,
        changed_at,
        changed_by_employee_id,
        change_reason,
        created_at,
        updated_at

    from source

)

select * from renamed