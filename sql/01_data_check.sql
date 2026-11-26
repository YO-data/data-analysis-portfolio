--sales_dataのデータチェック

SELECT
 COUNT(*) as total_records,
 COUNT(*) - COUNT(order_id) as null_order_id,
 COUNT(*) - COUNT(customer_id) as null_customer_id,
 COUNT(*) - COUNT(date) as null_date,
 COUNT(*) - COUNT(total_bill) as null_total_bill,
 COUNT(*) - COUNT(profit) as null_profit,
 MIN(date) as max_date,
 MAX(date) as min_date
FROM
 sales_data;


--weather_masterのデータチェック
SELECT
 COUNT(*) as total_records,
 COUNT(DISTINCT date) as dist_date,
 COUNT(*) - COUNT(weather) as null_weather,
 MIN(date),
 MAX(date)
FROM
 weather_master;


--customers_masterのデータチェック
SELECT
 COUNT(*) as total_records,
 COUNT(DISTINCT customer_id) as dist_date,
 COUNT(*) - COUNT(customer_age) as null_age,
 COUNT(*) - COUNT(customer_gender) as null_gender
FROM
 customers_master;
