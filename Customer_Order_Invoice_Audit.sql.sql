WITH CustomerOrders AS (
    SELECT 
        o.CustomerID,
        COUNT(DISTINCT o.OrderID) AS TotalNBOrders,
        SUM(ol.Quantity * ol.UnitPrice) AS OrdersTotalValue
    FROM Sales.Orders o
    JOIN Sales.OrderLines ol ON ol.OrderID = o.OrderID
    WHERE o.OrderID IN (SELECT OrderID FROM Sales.Invoices)
    GROUP BY o.CustomerID
),
CustomerInvoices AS (
    SELECT 
        i.CustomerID,
        COUNT(DISTINCT i.InvoiceID) AS TotalNBInvoices,
        SUM(il.Quantity * il.UnitPrice) AS InvoicesTotalValue
    FROM Sales.Invoices i
    JOIN Sales.InvoiceLines il ON il.InvoiceID = i.InvoiceID
    WHERE i.OrderID IS NOT NULL
    GROUP BY i.CustomerID
)
SELECT 
    c.CustomerID,
    c.CustomerName,
    ISNULL(co.TotalNBOrders, 0) AS TotalNBOrders,
    ISNULL(ci.TotalNBInvoices, 0) AS TotalNBInvoices,
    ISNULL(co.OrdersTotalValue, 0) AS OrdersTotalValue,
    ISNULL(ci.InvoicesTotalValue, 0) AS InvoicesTotalValue,
    ABS(ISNULL(co.OrdersTotalValue, 0) - ISNULL(ci.InvoicesTotalValue, 0)) AS AbsoluteValueDifference
FROM Sales.Customers c
LEFT OUTER JOIN CustomerOrders co ON co.CustomerID = c.CustomerID
LEFT OUTER JOIN CustomerInvoices ci ON ci.CustomerID = c.CustomerID
WHERE ISNULL(co.TotalNBOrders, 0) > 0
ORDER BY 
    AbsoluteValueDifference DESC,
    TotalNBOrders ASC,
    c.CustomerName ASC;