SELECT name, setting FROM pg_settings WHERE name IN ('archive_mode','archive_command','archive_library','wal_level') ORDER BY name;

SELECT archived_count,last_archived_wal,last_archived_time,failed_count,last_failed_wal,last_failed_time,stats_reset FROM pg_stat_archiver;

SELECT * FROM pg_stat_progress_basebackup;