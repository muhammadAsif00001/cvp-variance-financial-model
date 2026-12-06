-- ============================================================================
-- Project: ERP General Ledger Extraction for CVP & Flexible Budget Variance Model
-- Author: Asif Ali (github.com/muhammadAsif00001)
-- Purpose: Aggregate actual cost pools and revenue by product line for Excel model
-- ============================================================================

SELECT
    product_line,
    SUM(units_sold) AS actual_units,
    ROUND(SUM(net_sales_amount), 2) AS actual_revenue_inr,
    ROUND(SUM(direct_material_cost + direct_labor_cost + variable_overhead), 2) AS total_variable_cost_inr,
    ROUND(SUM(net_sales_amount) - SUM(direct_material_cost + direct_labor_cost + variable_overhead), 2) AS total_contribution_inr,
    ROUND(
        ((SUM(net_sales_amount) - SUM(direct_material_cost + direct_labor_cost + variable_overhead))
        / NULLIF(SUM(net_sales_amount), 0)) * 100,
        2
    ) AS pv_ratio_pct,
    ROUND(SUM(allocated_fixed_cost), 2) AS fixed_cost_inr,
    ROUND(
        SUM(allocated_fixed_cost) /
        NULLIF((SUM(net_sales_amount) - SUM(direct_material_cost + direct_labor_cost + variable_overhead))
        / NULLIF(SUM(net_sales_amount), 0), 0),
        2
    ) AS breakeven_sales_inr
FROM gl_product_profitability
WHERE fiscal_year = '2025-26'
GROUP BY product_line
ORDER BY total_contribution_inr DESC;
