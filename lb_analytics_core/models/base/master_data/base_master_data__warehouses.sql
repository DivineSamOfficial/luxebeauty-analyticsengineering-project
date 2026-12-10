{{
  config(
    tags = ['base', 'master_data']
    )
}}

with warehouses_source as (

    select * from {{ source('master_data', 'warehouses') }}

),

warehouses_columns as (

    select
        warehouse_id,
        warehouse_code,
        warehouse_name,
        warehouse_type,
        company_gst_registration_id,
        state_id,
        address_line1,
        address_line2,
        city,
        pincode,
        latitude,
        longitude,
        storage_area_sqft,
        replenishment_warehouse_id,
        opened_date,
        closed_date,
        warehouse_status,
        created_at,
        updated_at

    from warehouses_source

)

select * from warehouses_columns