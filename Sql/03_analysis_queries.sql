--- Total Revenue (GMV)
SELECT 
    ROUND(SUM(price + freight_value), 2) AS total_gmv
FROM order_items;

--- Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

--- Delivered Orders (Successful)
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

--- Cancelled Orders
SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'canceled';

--- Conversion Funnel
SELECT 
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

--- Average Order Value (AOV)
SELECT 
    ROUND(SUM(price + freight_value) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM order_items;

--- Revenue from Delivered Orders ONLY
SELECT 
    ROUND(SUM(oi.price + oi.freight_value), 2) AS delivered_revenue
FROM order_items oi
JOIN orders o 
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

--- Revenue Lost from Cancelled Orders
SELECT 
    ROUND(SUM(oi.price + oi.freight_value), 2) AS cancelled_revenue_loss
FROM order_items oi
JOIN orders o 
ON oi.order_id = o.order_id
WHERE o.order_status = 'canceled';

--- REVENUE SUMMARY
SELECT 
    ROUND(SUM(CASE WHEN o.order_status = 'delivered' 
        THEN oi.price + oi.freight_value END), 2) AS delivered_revenue,
        
    ROUND(SUM(CASE WHEN o.order_status = 'canceled' 
        THEN oi.price + oi.freight_value END), 2) AS cancelled_revenue,
        
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue

FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id;

--- LEAKAGE %
SELECT 
    ROUND(
        100 * SUM(CASE WHEN o.order_status = 'canceled' 
            THEN oi.price + oi.freight_value END)
        / SUM(oi.price + oi.freight_value),
    2) AS leakage_percentage

FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id;

--- CATEGORY LEVEL LEAKAGE
SELECT 
    p.product_category_name,
    
    ROUND(SUM(CASE WHEN o.order_status = 'delivered' 
        THEN oi.price + oi.freight_value END), 2) AS delivered_revenue,
        
    ROUND(SUM(CASE WHEN o.order_status = 'canceled' 
        THEN oi.price + oi.freight_value END), 2) AS cancelled_revenue,
        
    ROUND(
        100 * SUM(CASE WHEN o.order_status = 'canceled' 
            THEN oi.price + oi.freight_value END)
        / SUM(oi.price + oi.freight_value),
    2) AS leakage_percentage

FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id

GROUP BY p.product_category_name
ORDER BY leakage_percentage DESC;

--- SELLER LEVEL LEAKAGE
SELECT 
    oi.seller_id,
    
    ROUND(SUM(CASE WHEN o.order_status = 'canceled' 
        THEN oi.price + oi.freight_value END), 2) AS cancelled_revenue,
        
    COUNT(DISTINCT oi.order_id) AS total_orders

FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id

GROUP BY oi.seller_id
ORDER BY cancelled_revenue DESC
LIMIT 10;

--- DELIVERY DELAY VS REVIEW SCORE
SELECT 
    r.review_score,
    
    ROUND(AVG(
        DATEDIFF(o.order_delivered_customer_date, 
                 o.order_estimated_delivery_date)
    ), 2) AS avg_delay_days

FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'

GROUP BY r.review_score
ORDER BY r.review_score;

--- PAYMENT METHOD IMPACT
SELECT 
    op.payment_type,
    COUNT(DISTINCT o.order_id) AS total_orders,
    
    SUM(CASE WHEN o.order_status = 'canceled' THEN 1 ELSE 0 END) AS cancelled_orders

FROM orders o
JOIN order_payments op ON o.order_id = op.order_id

GROUP BY op.payment_type
ORDER BY cancelled_orders DESC;

-- TOP CUSTOMERS BY SPENDING
Select o.customer_id,
	Round(Sum(oi.price + oi.freight_value), 2) As total_spent
From orders o
Join order_items oi
On o.order_id = oi.order_id

Where o.order_status = 'delivered'

group by o.customer_id
order by total_spent DESC
limit 10;

--- CUSTOMER RANKING
Select customer_id, total_spent,
	Rank() Over (Order By total_spent DESC) As customer_rank
From (
	Select
		o.customer_id,
        Round(Sum(oi.price + oi.freight_value), 2) As total_spent
	From orders o
    Join order_items oi
    On o.order_id = oi.order_id
    Where o.order_status = 'delivered'
    Group By o.customer_id
)t;

--- MONTHLY REVENUE TREND
Select
	date_format(o.order_purchase_timestamp, '%Y-%m') As order_month,
    Round(Sum(oi.price + oi.freight_value), 2) As monthly_revenue
From orders o
Join order_items oi
On o.order_id = oi.order_id
Where o.order_status = 'delivered'

group by order_month
order by order_month;

--- MONTHLY GROWTH %
WITH monthly_revenue AS (

    SELECT 
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        
        ROUND(SUM(oi.price + oi.freight_value), 2) AS revenue

    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY order_month
)

SELECT 
    order_month,
    revenue,
    
    LAG(revenue) OVER (ORDER BY order_month) AS previous_month_revenue,
    
    ROUND(
        100 * (
            revenue - LAG(revenue) OVER (ORDER BY order_month)
        )
        /
        LAG(revenue) OVER (ORDER BY order_month),
    2) AS growth_percentage

FROM monthly_revenue;

--- RUNNING REVENUE
With monthly_revenue AS(
	Select
		date_format(o.order_purchase_timestamp, '%Y-%m') As order_month,
        round(Sum(oi.price + oi.freight_value), 2) As revenue
	From orders o
    Join order_items oi
    On o.order_id = oi.order_id
    Where o.order_status = 'delivered'
    group by order_month
)
Select
	order_month,
    revenue,
    Sum(revenue) Over(order by order_month) As cummulative_revenue
From monthly_revenue;

--- REPEAT CUSTOMERS
Select customer_id, Count(Distinct order_id) As total_orders
From orders
group by customer_id
Having total_orders > 1
order by total_orders DESC;

--- DELIVERY DELAY ANALYSIS
SELECT 
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        ),
    2) AS avg_delivery_delay_days

FROM orders

WHERE order_status = 'delivered';


