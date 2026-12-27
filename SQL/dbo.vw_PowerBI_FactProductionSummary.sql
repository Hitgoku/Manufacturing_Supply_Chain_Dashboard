CREATE VIEW dbo.vw_PowerBI_FactProductionSummary AS
SELECT
  d.YearNumber, d.QuarterNumber, d.MonthNumber, d.MonthName,
  CAST(CONCAT(d.YearNumber, RIGHT('00' + CAST(d.MonthNumber AS VARCHAR(2)), 2)) AS INT) AS 
YearMonthKey,
  f.FactoryKey, f.FactoryCode, f.FactoryName, f.City, f.Country, f.Region, f.PlantType,
  p.BusinessUnitCode, p.BusinessUnitName, p.SegmentCode, p.SegmentName,
  p.SubsegmentCode, p.SubsegmentName, p.ProductCategoryCode, p.ProductCategoryName, 
p.TechnologyType,
  SUM(fp.UnitsProduced)    AS ProductionVolume,
  SUM(fp.UnitsGood)        AS GoodUnits,
  SUM(fp.UnitsScrap)       AS ScrapUnits,
  SUM(fp.ProductionHours)  AS ProductionHours,
  SUM(fp.DowntimeHours)    AS DowntimeHours,
  SUM(fp.StandardCost)     AS StandardCost,
  SUM(fp.ActualCost)       AS ActualCost,
  CAST(SUM(fp.UnitsGood) * 100.0 / NULLIF(SUM(fp.UnitsProduced), 0) AS DECIMAL(18,2)) 
AS YieldPct,
  CAST(SUM(fp.UnitsScrap) * 100.0 / NULLIF(SUM(fp.UnitsProduced), 0) AS DECIMAL(18,2)) 
AS ScrapPct,
  CAST(SUM(fp.DowntimeHours) * 100.0 / NULLIF(SUM(fp.ProductionHours), 0) AS DECIMAL(18,2)) 
AS DowntimePct,
  CAST(SUM(fp.ActualCost - fp.StandardCost) AS DECIMAL(18,2)) 
AS CostVariance,
  CAST(SUM(fp.UnitsProduced) / NULLIF(SUM(fp.ProductionHours), 0) AS DECIMAL(18,2)) 
AS UnitsPerProductionHour,
  CAST(SUM(fp.UnitsGood) / NULLIF(SUM(fp.ProductionHours), 0) AS DECIMAL(18,2)) 
AS GoodUnitsPerHour,
  CAST((SUM(fp.ProductionHours) - SUM(fp.DowntimeHours)) * 100.0 / 
NULLIF(SUM(fp.ProductionHours), 0) AS DECIMAL(18,2)) AS PlantEfficiencyPct
FROM dbo.FactProduction fp
  JOIN dbo.DimDate    d ON fp.DateKey    = d.DateKey
  JOIN dbo.DimFactory f ON fp.FactoryKey = f.FactoryKey
  JOIN dbo.DimProduct p ON fp.ProductKey = p.ProductKey
GROUP BY d.YearNumber, d.QuarterNumber, d.MonthNumber, d.MonthName,
  f.FactoryKey, f.FactoryCode, f.FactoryName, f.City, f.Country, f.Region, f.PlantType,
  p.BusinessUnitCode, p.BusinessUnitName, p.SegmentCode, p.SegmentName,
  p.SubsegmentCode, p.SubsegmentName, p.ProductCategoryCode, p.ProductCategoryName, 
p.TechnologyType;