# Moodle: upgrading one version at a time

How I upgraded a production Moodle from 3.8 to 5.3 LTS. Moodle requires certain intermediate versions, and each version has its own PHP and database requirements, so jumping straight to the newest release usually fails.

## For each step
1. Check the target version's requirements in its release notes (PHP version, database version, extensions)
2. Back up the database, `moodledata` and the code
3. Put the site in maintenance mode: `php admin/cli/maintenance.php --enable`
4. Upgrade PHP or the database first if the new version needs it
5. Replace the code with the new version (keep `config.php`), then update plugins and themes
6. Run `php admin/cli/upgrade.php --non-interactive`
7. Purge caches: `php admin/cli/purge_caches.php`
8. Test logins, courses, quizzes and the plugins you rely on
9. Turn off maintenance mode: `php admin/cli/maintenance.php --disable`

Do it on a copy of the site first, then repeat on production.

## Moving into Docker
- One container each for the web server/PHP and the database, managed with Docker Compose
- `moodledata` and the database data on named volumes so they survive container rebuilds
- Cron as its own container or a scheduled `php admin/cli/cron.php`
- Upgrades become: back up, change the image tag, `docker compose up -d`, run the upgrade script
