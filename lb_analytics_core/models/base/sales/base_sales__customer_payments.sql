{{
  config(
    tags = ['base', 'sales']
    )
}}



with source as (

    select * from {{ source('sales', 'customer_payments') }}

),

renamed as (

    select
        customer_payment_id,
        payment_number,
        customer_id,
        order_id,
        payment_type,
        attempt_number,
        initiated_at,
        payment_date,
        payment_method_id,
        bank_account_id,
        amount,
        gateway_fee_amount,
        collected_by_shipping_carrier_id,
        gateway_reference,
        payment_status,
        failure_reason,
        completed_at,
        settlement_date,
        settlement_bank_transaction_id,
        reversed_at,
        reversal_reason,
        created_at,
        updated_at

    from source

)

select * from renamed
