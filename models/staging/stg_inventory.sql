with source as (
    select * from {{ source('public', 'table_inventory') }}
),

renamed as (
    select  store_id, product_id, quantity from source
)

select * from renamed