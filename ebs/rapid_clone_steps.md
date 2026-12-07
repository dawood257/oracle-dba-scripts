# Oracle EBS 12.2: Rapid Clone outline

High-level steps for cloning EBS 12.2 from a source (e.g. PROD) to a target (e.g. TEST). Always check the Oracle cloning note for EBS 12.2 that matches your AD/TXK level.

## On the source
1. Run `adpreclone.pl` on the database tier: `perl $ORACLE_HOME/appsutil/scripts/<CONTEXT>/adpreclone.pl dbTier`
2. Run `adpreclone.pl` on the apps tier (run file system): `perl $ADMIN_SCRIPTS_HOME/adpreclone.pl appsTier`
3. Copy the database (RMAN duplicate or backup and restore) and the apps tier file system

## On the target
4. Restore the database tier and run `perl adcfgclone.pl dbTier`
5. Copy the apps tier run file system and run `perl adcfgclone.pl appsTier`
6. Run AutoConfig if needed and start services

## Post-clone
- Change APPS, SYSADMIN and other passwords (never keep production passwords on a copy)
- Update profile options that point at production (URLs, printers, file paths)
- Point or disable the Workflow Notification Mailer so test emails don't reach real users
- Hold or cancel scheduled concurrent requests copied from production
- Check concurrent managers, forms and reports, and log in as a normal user
