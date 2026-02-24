SELECT State, COUNT(DISTINCT CustomerId) AS TotalCustomers
FROM customers
WHERE State IS NOT NULL
GROUP BY State
HAVING COUNT(DISTINCT CustomerId) > 10
ORDER BY State;

-- Find states that have more than 10 unique customers
-- Use HAVING because we are filtering after grouping
