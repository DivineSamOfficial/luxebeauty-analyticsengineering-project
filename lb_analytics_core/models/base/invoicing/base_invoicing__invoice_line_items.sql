{{
  config(
    tags = ['base', 'invoicing']
    )
}}

with invoice_line_items_source as (

    select * from {{ source('invoicing', 'invoice_line_items') }}

),

invoice_line_items_columns as (

    select
        invoice_line_item_id,
        invoice_id,
        line_number,
        line_type,
        order_line_item_id,
        shipment_line_item_id,
        product_id,
        hsn_code,
        quantity,
        unit_price,
        inclusive_unit_price,
        discount_percent,
        taxable_amount,
        gst_rate,
        cgst_amount,
        sgst_amount,
        igst_amount,
        line_total,
        created_at,
        updated_at

    from invoice_line_items_source

)

select * from invoice_line_items_columns