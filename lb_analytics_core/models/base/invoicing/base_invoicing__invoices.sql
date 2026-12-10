{{
  config(
    tags = ['base', 'invoicing']
    )
}}



with invoices_source as (

    select * from {{ source('invoicing', 'invoices') }}

),

invoices_columns as (

    select
        invoice_id,
        invoice_number,
        order_id,
        shipment_id,
        customer_id,
        company_gst_registration_id,
        warehouse_id,
        invoice_date,
        issued_at,
        customer_name,
        customer_gstin,
        billing_address_id,
        shipping_address_id,
        place_of_supply_state_id,
        is_inter_state,
        payment_term_id,
        due_date,
        taxable_amount,
        cgst_amount,
        sgst_amount,
        igst_amount,
        round_off_amount,
        total_amount,
        irn,
        irn_generated_at,
        invoice_status,
        cancelled_at,
        cancellation_reason,
        created_at,
        updated_at

    from invoices_source

)

select * from invoices_columns