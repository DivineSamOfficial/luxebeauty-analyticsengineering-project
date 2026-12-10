{{
  config(
    tags = ['base', 'invoicing']
    )
}}

with credit_note_line_items_source as (

    select * from {{ source('invoicing', 'credit_note_line_items') }}

),

credit_note_line_items_columns as (

    select
        credit_note_line_item_id,
        credit_note_id,
        line_number,
        invoice_line_item_id,
        sales_return_line_item_id,
        quantity,
        unit_price,
        discount_percent,
        taxable_amount,
        gst_rate,
        cgst_amount,
        sgst_amount,
        igst_amount,
        line_total,
        created_at,
        updated_at

    from credit_note_line_items_source

)

select * from credit_note_line_items_columns