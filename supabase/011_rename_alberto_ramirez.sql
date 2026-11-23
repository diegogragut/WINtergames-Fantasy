-- WINter Fantasy: Alberto Jimenez (Guaraní FC) is really Alberto Ramirez.
-- Run once in Supabase → SQL Editor (after 010_match_day_lock.sql).
-- Same player, same position, rating and price; only the name (and so the ID) changes.
-- Every saved squad, kick-off copy, result and adjustment moves to the new ID.

do $$
declare
  old_id constant text := 'guarani-fc--alberto-jimenez';
  new_id constant text := 'guarani-fc--alberto-ramirez';
begin
  insert into public.player_prices (player_id, pos, rating, price)
  select new_id, pos, rating, price from public.player_prices where player_id = old_id
  on conflict (player_id) do nothing;

  update public.squads
     set slots = array_replace(slots, old_id, new_id),
         captain = case when captain = old_id then new_id else captain end
   where old_id = any(slots) or captain = old_id;

  update public.squad_snapshots
     set slots = array_replace(slots, old_id, new_id),
         captain = case when captain = old_id then new_id else captain end
   where old_id = any(slots) or captain = old_id;

  update public.match_stats
     set events = (events - old_id) || jsonb_build_object(new_id, events -> old_id)
   where events ? old_id;
  update public.match_stats set gk_home = new_id where gk_home = old_id;
  update public.match_stats set gk_away = new_id where gk_away = old_id;

  update public.positions set player_id = new_id where player_id = old_id;
  update public.player_adjustments set player_id = new_id where player_id = old_id;

  delete from public.player_prices where player_id = old_id;
end $$;
