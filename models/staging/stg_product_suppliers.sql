with source as (
    select * from {{ source('public', 'table_product_suppliers') }}
),

renamed as (
    select product_id, supplier_id from source
)

select * from renamed