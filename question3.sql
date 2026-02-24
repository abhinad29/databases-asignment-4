SELECT State, COUNT(DISTINCT CustomerId) AS TotalCustomers
FROM customers
WHERE State IS NOT NULL
GROUP BY State
ORDER BY State;

-- Count how many unique customers are in each state
-- Exclude NULL states
-- Order alphabetically by state
