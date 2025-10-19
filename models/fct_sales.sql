with cte as (SELECT 
Reference_ID,
Product_Name, 
Sales_Agent_Name,
Country, 
Campaign_Name, 
Source, 
(Total_Amount + COALESCE(Total_Rebill_Amount, 0) - COALESCE(Returned_Amount, 0)) AS revenue_including_rebill_refund,
Total_Rebill_Amount as revenue_from_rebill, 
Number_Of_Rebills, 
Discount_Amount, 
Returned_Amount, 
Return_Date_Kyiv AS return_at_kyiv,
COALESCE(DATETIME(Return_Date_Kyiv, 'UTC')) AS return_at_utc,
COALESCE(DATETIME(Return_Date_Kyiv, 'America/New_York')) AS return_at_new_york,
(case when Return_Date_Kyiv is not null then CAST(DATE_DIFF(Return_Date_Kyiv,Order_Date_Kyiv, DAY) AS STRING) else "N/A" end) as diff_startdate_returndate,
Order_Date_Kyiv AS order_at_kyiv,
COALESCE(DATETIME(Order_Date_Kyiv, 'UTC')) AS order_at_utc,
COALESCE(DATETIME(Order_Date_Kyiv, 'America/New_York')) AS order_at_new_york
from raw.origin)


select 
Reference_ID,
coalesce(Product_Name,"N/A") as Product_Name,
coalesce(Sales_Agent_Name,"N/A") as Sales_Agent_Name,
coalesce(Country,"N/A") as Country,
coalesce(Campaign_Name,"N/A") as Campaign_Name,
coalesce(Source, "N/A") as Source,
revenue_including_rebill_refund,
revenue_from_rebill,
number_of_rebills,
discount_amount,
returned_amount, 
return_at_kyiv,
return_at_utc,
return_at_new_york,
coalesce(diff_startdate_returndate, 'N/A') as diff_startdate_returndate,
order_at_kyiv,
order_at_utc,
order_at_new_york
from cte

