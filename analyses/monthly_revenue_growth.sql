WITH
  monthly_revenue AS (
  SELECT
    DATE(EXTRACT(year
      FROM
        order_at_kyiv), EXTRACT(month
      FROM
        order_at_kyiv), 1) AS sales_month,
    SUM(revenue_including_rebill_refund) AS current_month_revenue
  FROM
    myproject-475509.analytics.fct_sales
  GROUP BY
    sales_month),
  mothly_grow AS (
  SELECT
    sales_month,
    current_month_revenue,
    LAG(current_month_revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
  FROM
    monthly_revenue )
SELECT
  sales_month,
  current_month_revenue,
  previous_month_revenue,
  SAFE_DIVIDE(current_month_revenue - previous_month_revenue, previous_month_revenue) * 100 AS month_growth_percentage
FROM
  mothly_grow
ORDER BY
  sales_month