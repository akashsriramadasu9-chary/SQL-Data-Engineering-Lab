# 📊 SQL Data Engineering: WideWorldImporters Case Study

This repository contains advanced T-SQL solutions for the Microsoft WideWorldImporters database, focusing on data auditing, financial reporting, and revenue analysis.

## 📂 Project Structure & Files

| File Name | Description |
| :--- | :--- |
| **Customer_Order_Invoice_Audit.sql** | A data consistency audit comparing Order values vs. Invoice values. |
| **Data_Correction_First_Invoice.sql** | A targeted update query using subqueries to identify and correct pricing errors. |
| **sp_ReportCustomerTurnover.sql** | A complex T-SQL Stored Procedure with dynamic logic (Monthly, Quarterly, Yearly). |
| **Revenue_Loss_Analysis.sql** | An analytical query identifying the highest financial loss from un-invoiced orders. |

## 🛠 Skills Demonstrated
* **Data Integrity:** Identifying discrepancies between Orders and Invoices using absolute difference calculations.
* **Stored Procedures:** Developing dynamic T-SQL procedures with parameters and default value handling.
* **Financial Analytics:** Calculating Monthly, Quarterly, and Yearly turnover with NULL handling.
* **Revenue Intelligence:** Identifying "lost" revenue from orders that never converted to invoices.

---
*Developed as part of the Data Engineering curriculum.*
