# Olist E-Commerce — SQL Insights

## What I Learned

### INNER JOIN
- Connecting 2, 3, and 4 tables together using shared columns
- Each table connects through a common column (customer_id, order_id, seller_id)
- Only JOIN tables when you actually need data from them

### LEFT JOIN
- Keeps all rows from the left table even if there's no match
- Useful for finding missing or unmatched records

### LEFT JOIN + WHERE NULL
- Powerful pattern for finding records that don't exist in another table
- Example: customers who never placed an order

### Subquery
- A query inside another query
- Used when you need to answer a smaller question first
- Example: find orders above average price

---

## Key Findings

- São Paulo had the highest number of orders by far compared to other cities
- Many customers exist in the database who have never placed an order
- Order prices vary significantly — some orders are well above the average price

---

## Biggest Lesson
Choosing the right JOIN type depends on the business question:
- Want only matched records → INNER JOIN
- Want to include unmatched records → LEFT JOIN
- Want to find missing records → LEFT JOIN + WHERE NULL