CREATE DATABASE IF NOT EXISTS grc_compliance;
USE grc_compliance;

-- quick check after importing csv
SELECT * FROM controls LIMIT 10;

SELECT Framework, Implementation_Status, COUNT(*) AS cnt
FROM controls
GROUP BY Framework, Implementation_Status
ORDER BY Framework;

-- overall compliance % and avg maturity (SAMA vs NCA)
SELECT 
    Framework,
    COUNT(*) AS total_controls,
    SUM(Implementation_Status = 'Implemented') AS implemented,
    ROUND(SUM(Implementation_Status = 'Implemented') * 100.0 / COUNT(*), 1) AS compliance_rate,
    ROUND(AVG(Current_Maturity), 2) AS avg_maturity
FROM controls
GROUP BY Framework;

-- high & critical gaps below target maturity
SELECT 
    Control_ID,
    Framework,
    Control_Title,
    Owner_Department,
    Current_Maturity,
    Target_Maturity,
    Risk_Rating,
    Remediation_Due_Date
FROM controls
WHERE Current_Maturity < Target_Maturity
  AND Risk_Rating IN ('Critical', 'High')
ORDER BY Risk_Rating, Current_Maturity;

-- which departments own the most open gaps?
SELECT 
    Owner_Department,
    COUNT(*) AS open_gaps
FROM controls
WHERE Implementation_Status != 'Implemented'
GROUP BY Owner_Department
ORDER BY open_gaps DESC;
