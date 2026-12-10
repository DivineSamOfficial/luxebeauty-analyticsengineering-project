{{
  config(
    tags = ['base', 'sales']
    )
}}


with source as (

    select * from {{ source('sales', 'order_line_items') }}

),

renamed as (

    select
        order_line_item_id,
        order_id,
        line_number,
        product_id,
        quantity_ordered,
        list_price,
        unit_price,
        inclusive_unit_price,
        discount_percent,
        discount_type,
        taxable_amount,
        gst_rate,
        tax_amount,
        line_total,
        quantity_shipped,
        quantity_delivered,
        quantity_invoiced,
        quantity_cancelled,
        quantity_rto,
        quantity_return_requested,
        quantity_returnable,
        line_status,
        created_at,
        updated_at

    from source

)

select * from renamed