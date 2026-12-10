{{
  config(
    tags = ['base', 'shipping']
    )
}}

with shipments_source as (

    select * from {{ source('shipping', 'shipments') }}

),

shipments_columns as (

    select
        shipment_id,
        shipment_number,
        order_id,
        warehouse_id,
        shipping_address_id,
        shipping_carrier_id,
        tracking_number,
        is_cod,
        cod_amount,
        package_count,
        total_weight_kg,
        freight_cost_amount,
        eway_bill_number,
        planned_dispatch_date,
        dispatched_at,
        expected_delivery_date,
        delivered_at,
        rto_received_at,
        shipment_status,
        created_at,
        updated_at

    from shipments_source

)

select * from shipments_columns
