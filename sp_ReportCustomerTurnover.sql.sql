WITH UninvoicedOrders AS (
    SELECT 
        c.CustomerID,
        c.CustomerName,
        cc.CustomerCategoryName,
        o.OrderID
    FROM Sales.Customers c
    INNER JOIN Sales.CustomerCategories cc 
        ON cc.CustomerCategoryID = c.CustomerCategoryID
    INNER JOIN Sales.Orders o 
        ON o.CustomerID = c.CustomerID
    WHERE NOT EXISTS (
        SELECT 1 
        FROM Sales.Invoices i 
        WHERE i.OrderID = o.OrderID
    )
),
OrderValue AS (
    SELECT 
        uo.CustomerID,
        uo.CustomerName,
        uo.CustomerCategoryName,
        SUM(ol.Quantity * ol.UnitPrice) AS PotentialLoss
    FROM UninvoicedOrders uo
    INNER JOIN Sales.OrderLines ol 
        ON ol.OrderID = uo.OrderID
    GROUP BY 
        uo.CustomerID,
        uo.CustomerName,
        uo.CustomerCategoryName
),
RankedLoss AS (
    SELECT 
        CustomerCategoryName,
        CustomerName,
        CustomerID,
        PotentialLoss,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerCategoryName 
            ORDER BY PotentialLoss DESC, CustomerID
        ) AS RowNum
    FROM OrderValue
)
SELECT 
    CustomerCategoryName,
    PotentialLoss AS MaxLoss,
    CustomerName,
    CustomerID
FROM RankedLoss
WHERE RowNum = 1
ORDER BY PotentialLoss DESC;