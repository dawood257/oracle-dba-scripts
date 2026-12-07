-- Active sessions and who is blocking whom
SET LINESIZE 220 PAGESIZE 100
COLUMN username FORMAT A18
COLUMN machine  FORMAT A25
COLUMN event    FORMAT A35
SELECT sid, serial#, username, status, machine, sql_id, event,
       blocking_session, seconds_in_wait
FROM   v$session
WHERE  type = 'USER' AND status = 'ACTIVE'
ORDER  BY blocking_session NULLS LAST, seconds_in_wait DESC;

PROMPT === Blocking sessions only ===
SELECT blocking_session AS blocker, sid AS waiter, event, seconds_in_wait
FROM   v$session
WHERE  blocking_session IS NOT NULL;
