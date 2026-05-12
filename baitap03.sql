CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Patients p ON d.Dept_ID = p.Dept_ID
JOIN Invoices i ON p.Patient_ID = i.Patient_ID
GROUP BY d.Dept_Name;

-- Kiểm tra View
SELECT * FROM Department_Revenue_View;