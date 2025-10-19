SELECT
  DISTINCT Sales_Agent_Name,
  AVG(revenue_including_rebill_refund) AS avg_revenue,
  COUNT(DISTINCT reference_id) AS sold_cnt,
  AVG(discount_amount) AS avg_discount,
  SUM(revenue_including_rebill_refund) AS total_revenue,
  DENSE_RANK() OVER (ORDER BY SUM(revenue_including_rebill_refund) DESC) AS agent_rank
FROM
  myproject-475509.analytics.fct_sales
GROUP BY
  1
ORDER BY
  total_revenue desc