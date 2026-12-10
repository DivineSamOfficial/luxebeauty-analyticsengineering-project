{{
  config(
    tags = ['base', 'invoicing']
    )
}}

with credit_notes_source as (

    select * from {{ source('invoicing', 'credit_notes') }}

),

credit_notes_columns as (

    select
        credit_note_id,
        credit_note_number,
        invoice_id,
        customer_id,
        company_gst_registration_id,
        credit_note_date,
        reason,
        sales_return_id,
        is_inter_state,
        taxable_amount,
        cgst_amount,
        sgst_amount,
        igst_amount,
        round_off_amount,
        total_amount,
        irn,
        irn_generated_at,
        approved_by_employee_id,
        credit_note_status,
        created_at,
        updated_at

    from credit_notes_source

)

select * from credit_notes_columns