{{
  config(
    tags = ['base', 'master_data']
    )
}}

with employees_source as (

    select * from {{ source('master_data', 'employees') }}

),

employees_columns  as (

    select
        employee_id,
        employee_code,
        first_name,
        last_name,
        email,
        phone,
        department_id,
        warehouse_id,
        cost_center_id,
        manager_employee_id,
        job_title,
        job_level,
        approval_limit,
        monthly_gross_salary,
        hire_date,
        termination_date,
        employment_status,
        created_at,
        updated_at,
        deleted_at

    from employees_source

)

select * from employees_columns