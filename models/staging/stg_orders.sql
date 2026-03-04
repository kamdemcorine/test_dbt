with source as (
	select * from {{source('public', 'table_orders')}}
),

renamed as (
	select order_id ,
	    customer_id ,
		order_date,
		status as order_status,
		cast(total_amount as date)
	from source)
select * from renamed