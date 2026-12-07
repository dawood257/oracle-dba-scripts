-- Which Release Update is applied, and did datapatch finish?
-- Pair with:  $ORACLE_HOME/OPatch/opatch lspatches
SET LINESIZE 200 PAGESIZE 100
COLUMN description FORMAT A60
COLUMN action_time FORMAT A20
SELECT patch_id, action, status, description,
       TO_CHAR(action_time, 'YYYY-MM-DD HH24:MI') AS action_time
FROM   dba_registry_sqlpatch
ORDER  BY action_time;
