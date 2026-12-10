{{
  config(
    tags = ['base', 'shipping']
    )
}}

with shipment_line_items_source as (

    select * from {{ source('shipping', 'shipment_line_items') }}

),

shipment_line_items_columns as (

    select
        shipment_line_item_id,
        shipment_id,
        line_number,
        order_line_item_id,
        inventory_batch_id,
        quantity_shipped,
        picked_from_location_id,
        created_at,
        updated_at

    from shipment_line_items_source

)

select * from shipment_line_items_columns