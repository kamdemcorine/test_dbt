with suppliers as (
    select * from {{ ref('stg_suppliers') }}
),

product_suppliers as (
    select
        supplier_id,
        count(product_id)           as nb_products
    from {{ ref('stg_product_suppliers') }}
    group by supplier_id
),

final as (
    select
        s.supplier_id,
        s.name,
        s.contact_email,
        s.phone,
        coalesce(ps.nb_products, 0)         as nb_products
    from suppliers s
    left join product_suppliers ps  on s.supplier_id = ps.supplier_id
)

select * from final