with source as (
    select * from {{ source('public', 'table_suppliers') }}
),

renamed as (
    select supplier_id, name,contact_email,phone,address from source
)

select * from renamed