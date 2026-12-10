{{
  config(
    tags = ['base', 'master_data']
    )
}}

with customer_address_source as (

    select * from {{ source('master_data', 'customer_addresses') }}

),

customer_address_columns as (

    select
        customer_address_id,
        customer_id,
        address_label,
        is_billing_address,
        is_shipping_address,
        is_default_billing,
        is_default_shipping,
        contact_name,
        contact_phone,
        address_line1,
        address_line2,
        landmark,
        city,
        state_id,
        pincode,
        previous_customer_address_id,
        valid_from,
        default_billing_key,
        default_shipping_key,
        created_at,
        updated_at,
        deleted_at

    from customer_address_source

)

select * from customer_address_columns