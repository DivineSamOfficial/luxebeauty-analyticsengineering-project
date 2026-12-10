{{
  config(
    tags = ['base', 'master_data']
    )
}}

with states_source as (

    select * from {{ source('master_data', 'states') }}

),

states_columns as (

    select
        state_id,
        gst_state_code,
        state_code,
        state_name,
        is_union_territory,
        intra_state_tax_component,
        region,
        created_at,
        updated_at

    from states_source

)

select * from states_columns