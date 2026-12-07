# Database scripts

| Script | Use it to |
|---|---|
| `01_health_check.sql` | Check instance, PDBs, invalid objects and registry components |
| `02_tablespace_usage.sql` | Find tablespaces close to full, counting autoextend headroom |
| `03_patch_level.sql` | Confirm which Release Update is applied and that datapatch succeeded |
| `04_rman_backup_status.sql` | Review RMAN backups from the last 7 days |
| `05_sessions_and_locks.sql` | Find active and blocking sessions |
| `patch_19c_ru_checklist.md` | Step-by-step checklist for applying a 19c Release Update |

Run with `sqlplus / as sysdba @01_health_check.sql`. In a CDB, switch to the PDB you want to check with `ALTER SESSION SET CONTAINER = <pdb>;`.
