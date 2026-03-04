with source as (
    select * from {{ source('public', 'product_infos') }}
),

renamed as (
    select product_name, price, name_1, suppliers_count from source
)

select * from renamed