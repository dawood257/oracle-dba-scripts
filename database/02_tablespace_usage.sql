-- Tablespace usage including autoextend headroom
SET LINESIZE 200 PAGESIZE 100
COLUMN tablespace_name FORMAT A30
SELECT m.tablespace_name,
       ROUND(m.tablespace_size * t.block_size / 1024 / 1024 / 1024, 2) AS max_gb,
       ROUND(m.used_space      * t.block_size / 1024 / 1024 / 1024, 2) AS used_gb,
       ROUND(m.used_percent, 1)                                       AS used_pct
FROM   dba_tablespace_usage_metrics m
JOIN   dba_tablespaces t ON t.tablespace_name = m.tablespace_name
ORDER  BY m.used_percent DESC;
