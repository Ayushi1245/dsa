# Write your MySQL query statement below
select id ,
case 
when p_id IS NULL THEN "Root"
when id in (SELECT p_id FROM Tree) THEN "Inner"
ELSE "Leaf"
 END AS type
FROM Tree
ORDER BY id;