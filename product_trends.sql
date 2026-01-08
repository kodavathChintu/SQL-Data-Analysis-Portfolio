SELECT TOP 1
    g.Name AS Genre,
    COUNT(il.InvoiceLineId) AS TotalPurchases
FROM InvoiceLine il
    JOIN Invoice i
    ON il.InvoiceId = i.InvoiceId
    JOIN Customer c
    ON i.CustomerId = c.CustomerId
    JOIN Track t
    ON il.TrackId = t.TrackId
    JOIN Genre g
    ON t.GenreId = g.GenreId
WHERE c.Country = 'USA'
GROUP BY g.Name
ORDER BY TotalPurchases DESC;
