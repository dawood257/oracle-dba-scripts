-- Quick database health check (run as SYSDBA or a DBA user)
-- Oracle Database 19c / 21c / 23ai / 26ai
SET LINESIZE 200 PAGESIZE 100
COLUMN name FORMAT A12
COLUMN host_name FORMAT A30

PROMPT === Instance ===
SELECT instance_name, host_name, version_full, status, database_status,
       TO_CHAR(startup_time, 'YYYY-MM-DD HH24:MI') AS started
FROM   v$instance;

PROMPT === Database ===
SELECT name, open_mode, database_role, log_mode, cdb FROM v$database;

PROMPT === Pluggable databases ===
SELECT con_id, name, open_mode, restricted FROM v$pdbs ORDER BY con_id;

PROMPT === Invalid objects by owner ===
SELECT owner, object_type, COUNT(*) AS invalid_count
FROM   dba_objects
WHERE  status = 'INVALID'
GROUP  BY owner, object_type
ORDER  BY invalid_count DESC;

PROMPT === Components in the registry ===
COLUMN comp_name FORMAT A45
SELECT comp_id, comp_name, version, status FROM dba_registry ORDER BY comp_id;
