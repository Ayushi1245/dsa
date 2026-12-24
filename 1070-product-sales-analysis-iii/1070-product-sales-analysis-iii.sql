# Write your MySQL query statement below
select  s.product_id,
    s.year AS first_year,
    s.quantity,
    s.price
from Sales s
Join (SELECT
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id) f

    ON s.product_id = f.product_id
AND s.year = f.first_year
