SELECT DISTINCT customers.LastName, customers.Email
FROM customers
JOIN invoices
ON customers.CustomerId = invoices.CustomerId
WHERE customers.LastName IS NOT NULL
AND customers.Email IS NOT NULL;

-- Get the last name and email of customers who made at least one purchase
-- Join customers and invoices using CustomerId
-- Use DISTINCT so we do not repeat customers with multiple purchases