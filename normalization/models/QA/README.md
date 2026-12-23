# QA queries

Business questions I answer from the `dwh` models to check that the model works. The numbers come from mock data.

| Query | Question | What it practices / finds |
|---|---|---|
| Q1 | Monthly sales vs target | Joining different grains (order line vs month). Sales miss the target by about 9% every month. |
| Q2 | Most profitable categories | `total_cost` is computed once in `fact_sales`. Electronics earns the most, Apparel has the best margin. |
| Q3 | Most profitable segments | Same idea by segment. Margins are similar (about 34%). |
| Q4 | Shipping and delivery speed | Shipments have no region, so it goes through order, city and region. Air is the fastest mode. |
| Q5 | How long customers take to pay | Keeps only the first payment per invoice. Average is 19.3 days. |
| Q6 | Open invoices | `not exists` anti-join. 8 invoices are open. |
| Q7 | Did campaigns pay off | Orders have no campaign id, so it joins through a bridge and a date range. |
| Q8 | Do we hold enough stock | Latest snapshot per product with `row_number()`. Most products are overstocked. |
| Q9 | Which customers drive the business | Window total for the share. No customer is above 6.3% of sales. |
| Q10 | Which regions drive the business | Goes through `dim_city` to `dim_region`. Europe brings 31.5% of sales. |
| Q11 | Can we deliver each product to each region | `cross join` plus `left join` and `string_agg`. |
