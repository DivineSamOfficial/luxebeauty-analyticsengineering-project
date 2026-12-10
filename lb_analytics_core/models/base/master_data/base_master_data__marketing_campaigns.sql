{{
  config(
    tags = ['base', 'master_data']
    )
}}

with marketing_campaigns_source as (

    select * from {{ source('master_data', 'marketing_campaigns') }}

),

marketing_campaigns_columns as (

    select
        marketing_campaign_id,
        campaign_code,
        campaign_name,
        marketing_channel_id,
        business_unit_id,
        target_customer_type,
        season_tag,
        start_date,
        end_date,
        budget_amount,
        owner_employee_id,
        campaign_status,
        created_at,
        updated_at

    from marketing_campaigns_source

)

select * from marketing_campaigns_columns