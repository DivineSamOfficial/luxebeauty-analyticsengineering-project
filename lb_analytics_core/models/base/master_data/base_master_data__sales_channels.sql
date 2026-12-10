{{
  config(
    tags = ['base', 'master_data']
    )
}}

with sales_channels_source as (

    select * from {{ source('master_data', 'sales_channels') }}

),

sales_channels_columns as (

    select
        sales_channel_id,
        channel_code,
        channel_name,
        is_online,
        requires_shipment,
        allowed_customer_type,
        commission_percent,
        is_active,
        created_at,
        updated_at

    from sales_channels_source

)

select * from sales_channels_columns