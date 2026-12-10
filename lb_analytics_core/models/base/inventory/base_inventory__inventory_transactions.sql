{{
  config(
    tags = ['base', 'inventory']
    )
}}


with inventory_transactions_source as (

    select * from {{ source('inventory', 'inventory_transactions') }}

),

inventory_transactions_columns as (

    select
        inventory_transaction_id,
        transaction_at,
        warehouse_id,
        product_id,
        inventory_batch_id,
        warehouse_location_id,
        transaction_type,
        stock_status,
        quantity,
        unit_cost,
        value_change,
        goods_receipt_line_item_id,
        shipment_line_item_id,
        invoice_line_item_id,
        sales_return_line_item_id,
        return_inspection_id,
        stock_transfer_line_item_id,
        stock_adjustment_line_item_id,
        defective_stock_id,
        reversal_of_inventory_transaction_id,
        generation_run_id,
        created_at,
        updated_at

    from inventory_transactions_source

)

select * from inventory_transactions_columns