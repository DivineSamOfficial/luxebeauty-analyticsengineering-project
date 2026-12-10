{{
  config(
    tags = ['base', 'master_data']
    )
}}


with products_source as (

    select * from {{ source('master_data', 'products') }}

),

products_columns as (

    select
        product_id,
        sku,
        product_name,
        product_description,
        business_unit_id,
        product_category_id,
        product_brand_id,
        base_unit_of_measure_id,
        hsn_code,
        style_code,
        variant_size,
        variant_colour,
        list_price,
        mrp,
        pack_size,
        weight_kg,
        volume_litres,
        is_batch_tracked,
        has_expiry,
        shelf_life_days,
        warranty_months,
        is_returnable,
        reorder_level,
        reorder_quantity,
        launch_date,
        discontinued_date,
        product_status,
        created_at,
        updated_at,
        deleted_at

    from products_source

)

select * from products_columns