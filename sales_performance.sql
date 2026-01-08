SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    c.Country,
    SUM(i.Total) AS TotalSpent
FROM Customer c
    JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY 
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Country
ORDER BY TotalSpent DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;
