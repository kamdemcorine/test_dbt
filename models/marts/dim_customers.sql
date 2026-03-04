with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select
        customer_id,
        count(order_id)                     as total_orders,
        min(order_date)                     as first_order_date,
        max(order_date)                     as last_order_date
    from {{ ref('stg_orders') }}
    group by customer_id
),

order_revenue as (
    select
        o.customer_id,
        sum(oi.quantity * oi.unit_price)    as total_revenue
    from {{ ref('stg_orders') }} o
    join {{ ref('stg_order_items') }} oi on o.order_id = oi.order_id
    group by o.customer_id
),

final as (
    select
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        coalesce(o.total_orders, 0)         as total_orders,
        o.first_order_date,
        o.last_order_date,
        coalesce(r.total_revenue, 0)        as total_revenue,
        case
            when coalesce(o.total_orders, 0) > 5    then 'VIP'
            when coalesce(o.total_orders, 0) >= 2   then 'Régulier'
            else                                         'Nouveau'
        end                                 as customer_segment
    from customers c
    left join orders o          on c.customer_id = o.customer_id
    left join order_revenue r   on c.customer_id = r.customer_id
)

select * from final