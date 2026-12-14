-- 1. Brand Performance View (Wholesales, Retail, Production, Export, Import)
CREATE OR REPLACE VIEW public.vw_brand_performance AS
SELECT
    f.fact_id,
    b.brand_id,
    b.brand_name,
    f.metric_type,
    f.year_num,
    f.month_num,
    f.month_name,
    f.units
FROM public.fact_brand_performance f
JOIN public.dim_brand b ON f.brand_id = b.brand_id
ORDER BY b.brand_name, f.metric_type, f.year_num, f.month_num;

-- 2. Category & Engine-CC Performance View
CREATE OR REPLACE VIEW public.vw_category_performance AS
SELECT
    f.fact_id,
    c.category_id,
    c.category_name,
    c.sub_category,
    f.metric_type,
    f.year_num,
    f.month_num,
    f.month_name,
    f.units
FROM public.fact_category_performance f
JOIN public.dim_category c ON f.category_id = c.category_id
ORDER BY c.category_name, c.sub_category, f.metric_type, f.year_num, f.month_num;

-- 3. Car Model Wholesales View (Joined with Brand & Model Specs)
CREATE OR REPLACE VIEW public.vw_car_wholesales AS
SELECT
    f.fact_id,
    b.brand_id,
    b.brand_name,
    m.model_id,
    m.model_name,
    m.transmission,
    m.fuel_type,
    f.year_num,
    f.month_num,
    f.month_name,
    f.units
FROM public.fact_car_wholesales f
JOIN public.dim_car_model m ON f.model_id = m.model_id
JOIN public.dim_brand b ON m.brand_id = b.brand_id
ORDER BY b.brand_name, m.model_name, f.year_num, f.month_num;

-- 4. Row-Count Verification Across All 6 Tables
SELECT 'dim_brand' AS table_name, COUNT(*) AS row_count FROM public.dim_brand
UNION ALL SELECT 'dim_category', COUNT(*) FROM public.dim_category
UNION ALL SELECT 'dim_car_model', COUNT(*) FROM public.dim_car_model
UNION ALL SELECT 'fact_brand_performance', COUNT(*) FROM public.fact_brand_performance
UNION ALL SELECT 'fact_category_performance', COUNT(*) FROM public.fact_category_performance
UNION ALL SELECT 'fact_car_wholesales', COUNT(*) FROM public.fact_car_wholesales;