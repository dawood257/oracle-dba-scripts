-- RMAN backup jobs in the last 7 days
SET LINESIZE 200 PAGESIZE 100
COLUMN input_type FORMAT A12
COLUMN status FORMAT A24
SELECT session_key, input_type, status,
       TO_CHAR(start_time, 'YYYY-MM-DD HH24:MI') AS started,
       TO_CHAR(end_time,   'YYYY-MM-DD HH24:MI') AS ended,
       ROUND(elapsed_seconds / 60, 1)            AS minutes,
       output_bytes_display
FROM   v$rman_backup_job_details
WHERE  start_time > SYSDATE - 7
ORDER  BY start_time DESC;
