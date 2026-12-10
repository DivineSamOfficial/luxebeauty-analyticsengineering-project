{{
  config(
    tags = ['base', 'sales']
    )
}}

with source as (

    select * from {{ source('sales', 'orders') }}

),

source_renamed AS (

    select
        order_id,               
        customer_id,           
        sales_channel_id,       
        marketing_channel_id,   
        marketing_campaign_id,  
        fulfilment_type,        
        store_warehouse_id,    
        billing_address_id,     
        shipping_address_id,    
        payment_term_id,   
        sales_employee_id,      
        order_number,           
        order_placed_at,        
        order_date,             
        customer_po_reference,  
        requested_delivery_date,
        prices_include_tax,     
        items_taxable_amount,   
        items_tax_amount,       
        shipping_charge_amount, 
        order_total_estimate,   
        order_status,           
        hold_reason,            
        cancelled_at,           
        cancellation_reason,    
        created_at,             
        updated_at             

    from source

)

select * from source_renamed