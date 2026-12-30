-- models/staging/stg_orders.sql

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    CASE
        WHEN LOWER(TRIM(o.status)) = 'placed' THEN 'Placed'
        WHEN LOWER(TRIM(o.status)) = 'shipped' THEN 'Shipped'
        WHEN LOWER(TRIM(o.status)) = 'delivered' THEN 'Delivered'
        WHEN LOWER(TRIM(o.status)) IN ('cancelled', 'canceled') THEN 'Cancelled'
        WHEN LOWER(TRIM(o.status)) = 'returned' THEN 'Returned'
        ELSE TRIM(o.status)
    END AS status,
    o.order_amount
FROM {{ source('silver', 'orders') }} o
JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id

