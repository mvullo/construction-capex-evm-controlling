-- 1. Dimension Table: Master Project Portfolio (Cutoff date: 2025-06-30)
CREATE TABLE dim_projects (
    project_id VARCHAR(10) PRIMARY KEY,
    project_name VARCHAR(100),
    city VARCHAR(50),
    sector VARCHAR(50),
    project_manager VARCHAR(50),
    start_date DATE,
    planned_end_date DATE,
    cutoff_date DATE
);

-- 2. Fact Table 1: Baseline Budget / Bill of Quantities (BOQ)
CREATE TABLE fact_budget_boq (
    boq_id VARCHAR(15) PRIMARY KEY,
    project_id VARCHAR(10) FOREIGN KEY REFERENCES dim_projects(project_id),
    wbs_item VARCHAR(80),
    unit VARCHAR(10),
    budgeted_qty DECIMAL(18, 2),
    budgeted_unit_cost_eur DECIMAL(18, 2)
);

-- 3. Fact Table 2: Monthly Site Measurements & Actual Invoiced Costs
CREATE TABLE fact_site_measurements (
    measurement_id INT IDENTITY(1,1) PRIMARY KEY,
    boq_id VARCHAR(15) FOREIGN KEY REFERENCES fact_budget_boq(boq_id),
    measurement_month DATE,
    executed_qty DECIMAL(18, 2),
    actual_cost_eur DECIMAL(18, 2)
);
GO

-- 4. Populate Master Projects (4 Active Construction Projects in Germany)
INSERT INTO dim_projects VALUES
('PRJ-101', 'Spree Tech Hub Office', 'Berlin', 'Commercial', 'L. Weber', '2025-01-01', '2025-12-31', '2025-06-30'),
('PRJ-102', 'Prenzlauer Residential Quarter', 'Berlin', 'Residential', 'M. Hoffmann', '2025-02-01', '2025-11-30', '2025-06-30'),
('PRJ-103', 'Isar Logistics Center', 'Munich', 'Industrial', 'K. Schneider', '2025-01-01', '2025-10-31', '2025-06-30'),
('PRJ-104', 'Mainzer Data Center', 'Frankfurt', 'Infrastructure', 'T. Braun', '2025-01-01', '2025-12-31', '2025-06-30');

-- 5. Populate Baseline Budget (BOQ)
INSERT INTO fact_budget_boq VALUES
-- PRJ-101 (Berlin Commercial)
('BOQ-101-1', 'PRJ-101', 'Excavation & Earthworks', 'm3', 12000.00, 45.00),
('BOQ-101-2', 'PRJ-101', 'Structural Concrete C30/37', 'm3', 4500.00, 280.00),
('BOQ-101-3', 'PRJ-101', 'Curtain Wall Facade', 'm2', 3200.00, 420.00),
('BOQ-101-4', 'PRJ-101', 'HVAC & Electrical Systems', 'm2', 8500.00, 190.00),

-- PRJ-102 (Berlin Residential)
('BOQ-102-1', 'PRJ-102', 'Excavation & Earthworks', 'm3', 8000.00, 42.00),
('BOQ-102-2', 'PRJ-102', 'Structural Concrete C30/37', 'm3', 3100.00, 275.00),
('BOQ-102-3', 'PRJ-102', 'Thermal Facade & Insulation', 'm2', 4100.00, 165.00),
('BOQ-102-4', 'PRJ-102', 'Residential MEP Package', 'unit', 60.00, 14500.00),

-- PRJ-103 (Munich Industrial)
('BOQ-103-1', 'PRJ-103', 'Site Grading & Foundations', 'm3', 18000.00, 48.00),
('BOQ-103-2', 'PRJ-103', 'Heavy Structural Steel', 'ton', 950.00, 2400.00),
('BOQ-103-3', 'PRJ-103', 'Industrial Cladding & Roof', 'm2', 14000.00, 110.00),
('BOQ-103-4', 'PRJ-103', 'High-Load Electrical Grid', 'm2', 12000.00, 140.00),

-- PRJ-104 (Frankfurt Data Center)
('BOQ-104-1', 'PRJ-104', 'Deep Foundations & Piling', 'm', 4200.00, 310.00),
('BOQ-104-2', 'PRJ-104', 'Reinforced Concrete Shell', 'm3', 6800.00, 295.00),
('BOQ-104-3', 'PRJ-104', 'Precision Cooling & HVAC', 'kW', 2500.00, 1450.00),
('BOQ-104-4', 'PRJ-104', 'Backup Power & Generators', 'unit', 8.00, 320000.00);

-- 6. Populate Monthly Site Measurements & Actual Costs (Up to Cutoff: 2025-06-30)
INSERT INTO fact_site_measurements (boq_id, measurement_month, executed_qty, actual_cost_eur) VALUES
-- PRJ-101
('BOQ-101-1', '2025-02-28', 12000.00, 534000.00),
('BOQ-101-2', '2025-04-30', 2250.00, 635000.00),
('BOQ-101-2', '2025-06-30', 1800.00, 515000.00),
('BOQ-101-3', '2025-05-31', 1200.00, 510000.00),
('BOQ-101-3', '2025-06-30', 800.00, 342000.00),
('BOQ-101-4', '2025-05-31', 1500.00, 365000.00),
('BOQ-101-4', '2025-06-30', 1700.00, 420000.00),

-- PRJ-102
('BOQ-102-1', '2025-03-31', 8000.00, 328000.00),
('BOQ-102-2', '2025-05-31', 2400.00, 648000.00),
('BOQ-102-2', '2025-06-30', 700.00, 189000.00),
('BOQ-102-3', '2025-06-30', 2500.00, 405000.00),
('BOQ-102-4', '2025-06-30', 30.00, 429000.00),

-- PRJ-103
('BOQ-103-1', '2025-02-28', 18000.00, 855000.00),
('BOQ-103-2', '2025-04-30', 400.00, 1180000.00),
('BOQ-103-2', '2025-06-30', 350.00, 1040000.00),
('BOQ-103-3', '2025-05-31', 6000.00, 665000.00),
('BOQ-103-4', '2025-06-30', 4500.00, 635000.00),

-- PRJ-104
('BOQ-104-1', '2025-03-31', 4200.00, 1295000.00),
('BOQ-104-2', '2025-05-31', 4500.00, 1335000.00),
('BOQ-104-3', '2025-05-31', 700.00, 1245000.00),
('BOQ-104-3', '2025-06-30', 600.00, 1075000.00),
('BOQ-104-4', '2025-06-30', 3.00, 960000.00);
GO

-- 7. BOQ Item Level: Physical Progress, Unit Cost Variance & Earned Value
SELECT 
    p.project_id,
    p.project_name,
    p.city,
    b.boq_id,
    b.wbs_item,
    b.unit,
    b.budgeted_qty,
    SUM(m.executed_qty) AS executed_qty_to_date,
    ROUND((SUM(m.executed_qty) / b.budgeted_qty) * 100, 1) AS physical_progress_pct,
    b.budgeted_unit_cost_eur,
    ROUND(SUM(m.actual_cost_eur) / NULLIF(SUM(m.executed_qty), 0), 2) AS actual_unit_cost_eur,
    ROUND(SUM(m.executed_qty) * b.budgeted_unit_cost_eur, 0) AS earned_value_eur,
    ROUND(SUM(m.actual_cost_eur), 0) AS actual_cost_eur,
    ROUND((SUM(m.executed_qty) * b.budgeted_unit_cost_eur) - SUM(m.actual_cost_eur), 0) AS cost_variance_eur,
    ROUND((SUM(m.executed_qty) * b.budgeted_unit_cost_eur) / NULLIF(SUM(m.actual_cost_eur), 0), 2) AS cpi
FROM dim_projects p
INNER JOIN fact_budget_boq b ON p.project_id = b.project_id
LEFT JOIN fact_site_measurements m ON b.boq_id = m.boq_id
GROUP BY 
    p.project_id, p.project_name, p.city,
    b.boq_id, b.wbs_item, b.unit, b.budgeted_qty, b.budgeted_unit_cost_eur
ORDER BY cost_variance_eur ASC;

-- 8. Project Executive Summary: CPI & Estimate at Completion (EAC)
WITH boq_summary AS (
    SELECT 
        b.project_id,
        b.boq_id,
        (b.budgeted_qty * b.budgeted_unit_cost_eur) AS total_item_budget_eur,
        COALESCE(SUM(m.executed_qty), 0) * b.budgeted_unit_cost_eur AS item_earned_value_eur,
        COALESCE(SUM(m.actual_cost_eur), 0) AS item_actual_cost_eur
    FROM fact_budget_boq b
    LEFT JOIN fact_site_measurements m ON b.boq_id = m.boq_id
    GROUP BY b.project_id, b.boq_id, b.budgeted_qty, b.budgeted_unit_cost_eur
)
SELECT 
    p.project_id,
    p.project_name,
    p.city,
    p.project_manager,
    ROUND(SUM(s.total_item_budget_eur), 0) AS approved_budget_eur,
    ROUND(SUM(s.item_earned_value_eur), 0) AS earned_value_eur,
    ROUND(SUM(s.item_actual_cost_eur), 0) AS actual_cost_eur,
    ROUND(SUM(s.item_earned_value_eur) - SUM(s.item_actual_cost_eur), 0) AS cost_variance_eur,
    ROUND(SUM(s.item_earned_value_eur) / NULLIF(SUM(s.item_actual_cost_eur), 0), 2) AS project_cpi,
    ROUND(SUM(s.total_item_budget_eur) / NULLIF((SUM(s.item_earned_value_eur) / NULLIF(SUM(s.item_actual_cost_eur), 0)), 0), 0) AS forecast_eac_eur
FROM dim_projects p
INNER JOIN boq_summary s ON p.project_id = s.project_id
GROUP BY p.project_id, p.project_name, p.city, p.project_manager
ORDER BY cost_variance_eur ASC;