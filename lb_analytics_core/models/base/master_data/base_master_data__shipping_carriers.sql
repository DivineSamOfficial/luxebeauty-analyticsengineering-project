{{
  config(
    tags = ['base', 'master_data']
    )
}}

with shipping_carriers_source as (

    select * from {{ source('master_data', 'shipping_carriers') }}

),

shipping_carriers_columns as (

    select
        shipping_carrier_id,
        carrier_code,
        carrier_name,
        carrier_type,
        supplier_id,
        supports_cod,
        supports_reverse_pickup,
        tracking_number_prefix,
        tracking_url_template,
        is_active,
        created_at,
        updated_at

    from shipping_carriers_source

)

select * from shipping_carriers_columns