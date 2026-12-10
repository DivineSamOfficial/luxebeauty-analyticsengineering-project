{{
  config(
    tags = ['base', 'shipping']
    )
}}

with delivery_attempts_source as (

    select * from {{ source('shipping', 'delivery_attempts') }}

),

delivery_attempts_columns as (

    select
        delivery_attempt_id,
        shipment_id,
        attempt_number,
        attempted_at,
        attempt_outcome,
        failure_reason,
        received_by_name,
        proof_of_delivery_reference,
        cod_collected_amount,
        delivered_key,
        created_at,
        updated_at

    from delivery_attempts_source

)

select * from delivery_attempts_columns