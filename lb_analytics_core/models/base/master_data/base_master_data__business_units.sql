{{
  config(
    tags = ['base', 'master_data']
    )
}}

with business_units_source as (

    select * from {{ source('master_data', 'business_units') }}

),

business_units_columns as (

    select
        business_unit_id,
        business_unit_code,
        business_unit_name,
        industry_pack_code,
        description,
        revenue_account_id,
        sales_returns_account_id,
        cogs_account_id,
        launched_date,
        is_active,
        created_at,
        updated_at

    from business_units_source

)

select * from business_units_columns