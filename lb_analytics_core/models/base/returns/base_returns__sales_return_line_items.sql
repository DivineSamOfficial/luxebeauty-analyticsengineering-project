{{
  config(
    tags = ['base', 'returns']
    )
}}

with sales_return_line_items_source as (

    select * from {{ source('returns', 'sales_return_line_items') }}

),

sales_return_line_items_columns as (

    select
        sales_return_line_item_id,
        sales_return_id,
        line_number,
        order_line_item_id,
        invoice_line_item_id,
        return_reason,
        quantity_requested,
        quantity_approved,
        quantity_received,
        received_at,
        receiving_location_id,
        line_status,
        created_at,
        updated_at

    from sales_return_line_items_source

)

select * from sales_return_line_items_columns