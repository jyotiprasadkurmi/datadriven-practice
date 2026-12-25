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
  count(distinct product_name) as products_sold,
  sum(total_amount) as total_revenue
FROM transactions
INNER JOIN products USING (product_id)
where in_stock = 1
group by category
order by total_revenue desc;
