-- Aplicado exclusivamente al proyecto cartas-ifs.
create extension if not exists pg_cron with schema pg_catalog;
select cron.schedule('ifs-expired-sessions','*/10 * * * *',$job$delete from ifs_private.sessions where expires_at <= now();$job$);
