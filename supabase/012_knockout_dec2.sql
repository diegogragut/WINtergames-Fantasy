-- WINter Fantasy: two knockout matches on Wed 2 Dec, 12:30 Costa Rica time.
-- Run once in Supabase → SQL Editor (after 011_rename_alberto_ramirez.sql).
-- Keep in sync with FIXTURES in index.html (m13 Guaraní FC vs JogoBonito,
-- m14 Limon 2000 vs Ayotazo FC). Squads lock 12:25–13:15 and are copied at kick-off.
insert into public.fixtures (match_id, kickoff) values
  ('m13', '2026-12-02 12:30:00-06'),
  ('m14', '2026-12-02 12:30:00-06')
on conflict (match_id) do update set kickoff = excluded.kickoff;
