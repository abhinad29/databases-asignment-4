SELECT *
FROM (
    SELECT customers.State,
           customers.FirstName,
           customers.LastName,
           SUM(invoices.Total) AS TotalSpent,
           RANK() OVER (
               PARTITION BY customers.State
               ORDER BY SUM(invoices.Total) DESC
           ) AS RankInState
    FROM customers
    JOIN invoices
    ON customers.CustomerId = invoices.CustomerId
    WHERE customers.State IS NOT NULL
    GROUP BY customers.State, customers.CustomerId
)
WHERE RankInState = 1;


-- This query finds the top spending customer in each state.
-- First, we calculate how much each customer spent using SUM(invoices.Total).
-- GROUP BY is used to calculate total spending per customer.
-- RANK() is a window function that ranks customers within each state.
-- PARTITION BY customers.State means the ranking restarts for each state.
-- ORDER BY SUM(invoices.Total) DESC ranks highest spenders first.
-- We use FROM ( ... ) because we must first create the ranked results.
-- Then the outer query filters the results to only show RankInState = 1,
-- which gives us the top spender in each state.