{{
  config(
    tags = ['base', 'returns']
    )
}}

with sales_returns_source as (

    select * from {{ source('returns', 'sales_returns') }}

),

sales_returns_columns as (

    select
        sales_return_id,
        return_number,
        order_id,
        requested_at,
        return_method,
        return_warehouse_id,
        shipping_carrier_id,
        reverse_tracking_number,
        return_status,
        approved_by_employee_id,
        approved_at,
        rejection_reason,
        received_at,
        closed_at,
        created_at,
        updated_at

    from sales_returns_source

)

select * from sales_returns_columns