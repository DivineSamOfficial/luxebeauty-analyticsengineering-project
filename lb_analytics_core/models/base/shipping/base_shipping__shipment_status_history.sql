{{
  config(
    tags = ['base', 'shipping']
    )
}}

with shipment_status_history_source as (

    select * from {{ source('shipping', 'shipment_status_history') }}

),

shipment_status_history_columns as (

    select
        shipment_status_history_id,
        shipment_id,
        from_status,
        to_status,
        changed_at,
        changed_by_employee_id,
        change_reason,
        created_at,
        updated_at

    from shipment_status_history_source

)

select * from shipment_status_history_columns