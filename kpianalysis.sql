-- To fetch all records
SELECT COUNT(*) AS Total_records
FROM KPIDataset;

/*Shows how many orders are completed 
andpending*/
SELECT Order_Status,COUNT(*) AS order_count
FROM KPIDataset
GROUP BY Order_Status;

-- Average delay across all completed orders
SELECT ROUND(AVG(Delay_days), 2) AS avg_delay_days
FROM KPIDataset
WHERE Delay_days IS NOT NULL;

/* Count delayed and on-time orders when 
7 days is min order time ,late than this considered delay*/
SELECT
  CASE 
    WHEN Delay_days >7 THEN 'Delayed'
    ELSE 'On Time'
  END AS delivery_status,
  COUNT(*) AS order_count
FROM KPIDataset
WHERE Delay_days IS NOT NULL
GROUP BY delivery_status;

-- find out how many prod are Defective_Units

SELECT SUM(Defective_Units) AS total_defective_units,
  SUM(Quantity) AS total_units,
ROUND((SUM(Defective_units)*100)/SUM(Quantity),2) AS defect_percent
FROM KPIDataset WHERE Defective_Units IS NOT NULL;

-- which supplies have more defect%

SELECT Supplier,ROUND((SUM(Defective_Units)*100)/SUM(Quantity)) as decfect_perecent
FROM KPIDataset WHERE Defective_Units IS NOT NULL 
GROUP BY Supplier;

--best to worst supplier
SELECT Supplier, COUNT(*) AS total_orders,ROUND(AVG(Delay_days),2) AS avg_delay,ROUND((SUM(Defective_Units)*100.0)/SUM(Quantity),2) AS defect_percent
FROM KPIDataset
WHERE Delay_days IS NOT NULL
GROUP BY Supplier
ORDER BY defect_percent ASC, avg_delay ASC;

-- High risk Orders details
-- Numeric columns are treated as text dtype so we casted it as real dtype  
SELECT * FROM KPIDataset
WHERE Defective_Units IS NOT NULL 
AND Quantity IS NOT NULL
AND CAST(Defective_Units AS REAL)>CAST(Quantity AS REAL)/5;
