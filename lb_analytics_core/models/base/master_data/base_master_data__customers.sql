{{
  config(
    tags = ['base', 'master_data']
    )
}}

with customers_source as (

    select * from {{ source('master_data', 'customers') }}

),

customers_columns as (

    select
        customer_id,
        customer_code,
        customer_type,
        customer_segment,
        customer_name,
        contact_person_name,
        email,
        phone,
        gst_registration_type,
        gstin,
        pan,
        payment_term_id,
        credit_limit,
        sales_employee_id,
        acquisition_marketing_channel_id,
        acquisition_marketing_campaign_id,
        acquisition_date,
        customer_status,
        created_at,
        updated_at,
        deleted_at

    from customers_source

)

select * from customers_columns
