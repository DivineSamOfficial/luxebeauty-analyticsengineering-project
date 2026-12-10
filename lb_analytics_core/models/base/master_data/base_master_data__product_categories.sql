{{
  config(
    tags = ['base', 'master_data']
    )
}}


with product_categories_source as (

    select * from {{ source('master_data', 'product_categories') }}

),

product_categories_columns as (

    select
        product_category_id,
        category_code,
        category_name,
        parent_category_id,
        business_unit_id,
        category_level,
        is_leaf,
        return_window_days,
        is_active,
        created_at,
        updated_at

    from product_categories_source

)

select * from product_categories_columns