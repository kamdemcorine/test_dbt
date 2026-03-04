with products as (
    select * from {{ ref('stg_product') }}
),

categories as (
    select * from {{ ref('stg_categories') }}
),

product_infos as (
    select * from {{ ref('stg_product_infos') }}
),

inventory as (
    select
        product_id,
        sum(quantity)  as total_stock
    from {{ ref('stg_inventory') }}
    group by product_id
),

final as (
    select
        p.product_id,
        p.name,
        p.price,
        c.category_id,
        coalesce(i.total_stock, 0)      as total_stock
    from products p
    left join categories c      on p.category_id  = c.category_id
    left join inventory i       on p.product_id   = i.product_id
)

select * from final