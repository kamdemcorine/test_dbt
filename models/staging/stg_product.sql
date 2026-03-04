with source as (
    select * from {{ source('public', 'table_products') }}
),

renamed as (
    select product_id, name, description, stock_quantity, category_id, created_at, price from source
)

select * from renamed