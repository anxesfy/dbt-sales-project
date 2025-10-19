SELECT
  Sales_Agent_Name,
  AVG(discount_amount) AS average_discount
FROM
  myproject-475509.analytics.fct_sales
WHERE
  discount_amount > 0
GROUP BY
  Sales_Agent_Name
HAVING
  AVG(discount_amount) > (
  SELECT
    AVG(discount_amount)
  FROM
    myproject-475509.analytics.fct_sales
  WHERE
    discount_amount >0)
ORDER BY
  average_discount desc