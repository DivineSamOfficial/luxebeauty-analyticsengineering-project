{{
  config(
    tags = ['base', 'returns']
    )
}}

with return_inspections_source as (

    select * from {{ source('returns', 'return_inspections') }}

),

return_inspections_columns as (

    select
        return_inspection_id,
        sales_return_line_item_id,
        inspection_sequence,
        inspected_at,
        inspected_by_employee_id,
        quantity_inspected,
        quantity_sellable,
        quantity_defective,
        quantity_further_inspection,
        inspection_result,
        defect_reason,
        inspection_notes,
        created_at,
        updated_at

    from return_inspections_source

)

select * from return_inspections_columns