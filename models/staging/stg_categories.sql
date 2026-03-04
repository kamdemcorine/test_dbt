with source as (
    select * from {{ source('public', 'table_categories') }}
),

renamed as (
    select category_id, name, description from source
)

select * from renamed