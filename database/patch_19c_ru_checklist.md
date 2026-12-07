# Oracle 19c Release Update: checklist

My working checklist for applying a 19c Release Update (RU) on a single-instance database on Linux. Always follow the README that ships with the patch: it has the exact steps for that RU.

## Before
- [ ] Read the RU README and known issues for your platform
- [ ] Check the current level: `opatch lspatches` and `03_patch_level.sql`
- [ ] Take a full RMAN backup (or a restore point on non-production) and back up `$ORACLE_HOME`
- [ ] Download the RU and the required OPatch version (patch 6880880)
- [ ] Upgrade OPatch in `$ORACLE_HOME/OPatch` and confirm with `opatch version`
- [ ] Run the conflict check: `opatch prereq CheckConflictAgainstOHWithDetail -ph ./`
- [ ] Note invalid objects before patching (`01_health_check.sql`)

## Apply
- [ ] Stop the listener and the database (and any other process using the home)
- [ ] If files are still busy, find the process: `fuser $ORACLE_HOME/lib/*.so`
- [ ] `opatch apply` from the unzipped patch directory
- [ ] Start the database and open all PDBs: `ALTER PLUGGABLE DATABASE ALL OPEN;`
- [ ] Run `$ORACLE_HOME/OPatch/datapatch -verbose`

## After
- [ ] `@?/rdbms/admin/utlrp.sql` to recompile invalid objects
- [ ] Confirm `dba_registry_sqlpatch` shows SUCCESS for the new RU
- [ ] Compare invalid objects with the "before" list
- [ ] Check the alert log for errors
- [ ] Start the listener and test application connections
- [ ] Record what was done, with timings
