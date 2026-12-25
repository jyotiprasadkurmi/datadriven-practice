/*
SELECT
  category,
  count(transaction_id) as products_sold,
  sum(total_amount) as total_revenue
FROM products AS i
inner JOIN transactions AS ii USING (product_id)
where in_stock = true
group by category
order by total_revenue desc;
*/
SELECT
  category,
  COUNT(DISTINCT product_name) AS products_sold,
  SUM(total_amount) AS total_revenue
FROM transactions
INNER JOIN products USING (product_id)
WHERE in_stock = 1
GROUP BY category
ORDER BY total_revenue DESC
