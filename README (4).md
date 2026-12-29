# E-Commerce Database Design (MySQL 8.0)

A 3NF transactional (OLTP) database for an online store in Saudi Arabia, with fictional sample data.

![ERD](erd.png)

## Tables

cities, customers, products, orders, order_items, payments

## Design decisions

- **3NF:** region depends on the city, not on the customer, so it is stored in `cities`. This prevents update anomalies.
- **Junction table:** `order_items` resolves the many-to-many relationship between orders and products.
- **Historical price:** `unit_price` is stored per order item, so later price changes do not affect old orders.
- **Split payments:** one order can have many payments, so partial payments and balances can be tracked.
- **DECIMAL(12,2):** avoids floating-point rounding errors in money.
- **Constraints:** PK, FK, UNIQUE and CHECK rules protect data integrity inside the database.

## How to run

Requires MySQL 8.0.16 or later, because earlier versions ignore CHECK constraints.

1. Run `schema.sql`
2. Run `seed.sql`
3. Run `queries.sql` (outstanding balances, customers with no orders, price changes, sales by region)

## Limitations

- Shipping addresses and returns are not modeled yet.
- Category is a text column; it would become its own table if categories needed attributes or a hierarchy.
- A CHECK constraint cannot compare payments with the order total, so overpayment must be prevented by a transaction or trigger.
