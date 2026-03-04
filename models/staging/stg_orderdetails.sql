with source as (
    select * from {{ source('public', 'h_orderdetails') }}
),

renamed as (
    select order_id, order_date, store_id, store_name, first_name, last_name, product_name, order_total_amount, quantity, unit_price, category_name, product_supplier_number from source
)

select * from renamed