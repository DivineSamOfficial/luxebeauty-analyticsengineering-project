{{
  config(
    tags = ['base', 'master_data']
    )
}}

with marketing_channels_source as (

    select * from {{ source('master_data', 'marketing_channels') }}

),

marketing_channels_columns as (

    select
        marketing_channel_id,
        channel_code,
        channel_name,
        channel_group,
        is_paid,
        supports_campaigns,
        is_active,
        created_at,
        updated_at

    from marketing_channels_source

)

select * from marketing_channels_columns