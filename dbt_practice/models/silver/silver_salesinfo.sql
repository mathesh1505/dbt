{{config (materialized='table') }}

with sales as(
    select sales_id,date_Sk,gross_amount,payment_method,{{multiply ('unit_price','quantity')}} as calculated_amount
    from {{ ref("bronze_sales") }}
),
customer as (
    select customer_sk,customer_code,gender
    from {{ref("bronze_customer")}}
),
product as (
    select product_sk,product_code,category
    from {{ref("bronze_product")}}
),

joined_query as (
select      
    sales.sales_id,sales.gross_amount,sales.payment_method,sales.calculated_amount,
    customer.customer_sk,customer.gender,
    product.category
from sales join 
customer on sales.sales_id = customer.customer_sk join 
product on customer.customer_sk = product.product_sk
)

select gender,category,sum(gross_amount) as total_sales
from joined_query
group by gender,category
order by total_sales desc