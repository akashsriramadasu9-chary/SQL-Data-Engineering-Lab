WITH InitialInvoice AS (
    SELECT TOP 1 inv.InvoiceID
    FROM Sales.Invoices inv
    WHERE inv.CustomerID = 1060
    ORDER BY inv.InvoiceID
),
InitialInvoiceLine AS (
    SELECT TOP 1 invline.InvoiceLineID
    FROM Sales.InvoiceLines invline
    INNER JOIN InitialInvoice ii ON invline.InvoiceID = ii.InvoiceID
    ORDER BY invline.InvoiceLineID
)
UPDATE invline
SET invline.UnitPrice = invline.UnitPrice + 20
FROM Sales.InvoiceLines invline
INNER JOIN InitialInvoiceLine iil ON invline.InvoiceLineID = iil.InvoiceLineID;

WITH InitialInvoice AS (
    SELECT TOP 1 inv.InvoiceID
    FROM Sales.Invoices inv
    WHERE inv.CustomerID = 1060
    ORDER BY inv.InvoiceID
)
SELECT 
    1060 AS CustomerId,
    'Anand Mudaliyar' AS CustomerName,
    SUM(invline.Quantity * invline.UnitPrice) AS InvoiceTotal
FROM Sales.InvoiceLines invline
INNER JOIN InitialInvoice ii ON invline.InvoiceID = ii.InvoiceID;