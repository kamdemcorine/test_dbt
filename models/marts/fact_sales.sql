with orders as (
    select * from {{ ref('stg_orders') }}
),

order_items as (
    select * from {{ ref('stg_order_items') }}
),

final as (
    select
        -- clé primaire
        oi.order_item_id,

        -- clés étrangères
        oi.order_id,
        o.customer_id,
        oi.product_id,

        -- date
        o.order_date,

        -- mesures
        oi.quantity,
        oi.unit_price,
        oi.quantity * oi.unit_price   as line_total,

        -- statut
        o.status                      as order_status

    from order_items oi
    left join orders o on oi.order_id = o.order_id
)

select * from final