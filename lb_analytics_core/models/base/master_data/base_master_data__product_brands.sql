{{
  config(
    tags = ['base', 'master_data']
    )
}}

with product_brands_source as (

    select * from {{ source('master_data', 'product_brands') }}

),

product_brands_columns as (

    select
        product_brand_id,
        brand_code,
        brand_name,
        brand_tier,
        is_private_label,
        is_active,
        created_at,
        updated_at

    from product_brands_source

)

select * from product_brands_columns