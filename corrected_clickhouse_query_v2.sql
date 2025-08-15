-- Original query with issues:
-- select serialno from vehengine.dwd_tag_car b final where state='0' and EXISTS(select serialno from vehengine.dwd_clean_result a where 1=1 and a.pt = '2025-08-07'  and a.t_end_date='99991231' and a.data_type='cj') ；

-- Corrected ClickHouse SQL query (Version 2):
SELECT b.serialno 
FROM vehengine.dwd_tag_car b FINAL 
WHERE b.state = '0' 
  AND EXISTS (
    SELECT 1 
    FROM vehengine.dwd_clean_result a 
    WHERE a.serialno = b.serialno 
      AND a.pt = '2025-08-07' 
      AND a.t_end_date = '99991231' 
      AND a.data_type = 'cj'
  );

-- Alternative approach using JOIN (if EXISTS doesn't work):
SELECT DISTINCT b.serialno 
FROM vehengine.dwd_tag_car b FINAL 
INNER JOIN vehengine.dwd_clean_result a ON b.serialno = a.serialno
WHERE b.state = '0' 
  AND a.pt = '2025-08-07' 
  AND a.t_end_date = '99991231' 
  AND a.data_type = 'cj';