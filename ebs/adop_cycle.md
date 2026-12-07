# Oracle EBS 12.2: ADOP online patching cycle

Commands for one full online patching cycle on EBS 12.2.x. Run as the applmgr OS user with the **run** edition environment sourced (`source <EBS_BASE>/EBSapps.env run`).

```bash
# 1. Start a new cycle (creates the patch edition and syncs the file systems)
adop phase=prepare

# 2. Apply one or more patches to the patch edition while users keep working
adop phase=apply patches=<patch_number>
# several patches at once:
adop phase=apply patches=<p1>,<p2> merge=yes

# 3. Compile and validate in the patch edition
adop phase=finalize

# 4. Short downtime: switch users to the patched edition
adop phase=cutover

# 5. Remove old editions and leftover objects
adop phase=cleanup

# Optional: sync the other file system now instead of at the next prepare
adop phase=fs_clone
```

Useful checks:

```bash
adop -status            # state of the current and last cycles
adop -status -detail    # per-phase detail
```

If a cycle has to be abandoned before cutover: `adop phase=abort`, then `adop phase=cleanup cleanup_mode=full`.
