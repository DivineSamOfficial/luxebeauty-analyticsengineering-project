{{
  config(
    tags = ['base', 'master_data']
    )
}}

with companies_source as (

    select * from {{ source('master_data', 'companies') }}

),

companies_columns as (

    select
        company_id,
        company_code,
        legal_name,
        trade_name,
        cin,
        pan,
        registered_state_id,
        registered_address_line1,
        registered_address_line2,
        registered_city,
        registered_pincode,
        incorporation_date,
        base_currency_code,
        fy_start_month,
        email,
        phone,
        website,
        created_at,
        updated_at

    from companies_source

)

select * from companies_columns