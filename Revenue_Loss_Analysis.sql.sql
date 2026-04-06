SELECT 
    c.*
FROM dbo.Customer c
CROSS APPLY (
    SELECT 
        p.CustomerId
    FROM dbo.Purchase p
    WHERE p.CustomerId = c.CustomerId
    GROUP BY p.CustomerId
    HAVING
        COUNT(DISTINCT p.ProductId) = (SELECT COUNT(*) FROM dbo.Product)
        AND SUM(p.Qty) > 50
) AS qc
ORDER BY c.CustomerId;