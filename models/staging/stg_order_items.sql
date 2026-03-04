with source as (
    select * from {{ source('public', 'table_order_items') }}
),

renamed as (
    select order_item_id, order_id, product_id, quantity,unit_price from source
)

select * from renamed