with source as (
    select * from {{ source('public', 'table_store') }}
),

renamed as (
    select store_id, name, location from source
)

select * from renamed