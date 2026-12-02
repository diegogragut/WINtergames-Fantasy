-- WINter Fantasy: knockout matches can be decided on penalties.
-- Run once in Supabase → SQL Editor (after 012_knockout_dec2.sql).
-- pen_winner = 'home' or 'away' when a drawn match was won on penalties.
-- The score stays the score after normal time (penalties are not goals).

alter table public.match_stats
  add column if not exists pen_winner text check (pen_winner in ('home', 'away'));

-- Dec 2 semi-final: Guaraní FC 3 – 3 JogoBonito, Guaraní FC won on penalties.
-- Keeps any player stats already entered for this match.
insert into public.match_stats (match_id, home_score, away_score, pen_winner, updated_at)
values ('m13', 3, 3, 'home', now())
on conflict (match_id) do update
  set home_score = excluded.home_score,
      away_score = excluded.away_score,
      pen_winner = excluded.pen_winner,
      updated_at = excluded.updated_at;
