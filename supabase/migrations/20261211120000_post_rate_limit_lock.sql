-- ── Rate limit des posts sans course ────────────────────────────
-- Le trigger comptait les posts de la dernière heure puis laissait passer
-- l'insertion : N requêtes envoyées en même temps voyaient toutes le même
-- compte et passaient toutes. Un verrou par utilisateur, relâché à la fin
-- de la transaction, fait passer ses inserts un par un.
create or replace function public.posts_before_insert() returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  -- auth.uid() est null uniquement pour postgres/service_role (seed, scripts)
  new.user_id    := coalesce(auth.uid(), new.user_id);
  new.created_at := now();
  new.hidden_at  := null;
  new.points     := new.pigeon_count * public.points_per_pigeon();

  if auth.uid() is not null then
    perform pg_advisory_xact_lock(hashtextextended(new.user_id::text, 0));
    if (
      select count(*) from public.posts
      where user_id = new.user_id
        and created_at > now() - interval '1 hour'
    ) >= public.max_posts_per_hour() then
      raise exception 'rate_limit_exceeded' using errcode = 'P0001';
    end if;
  end if;

  return new;
end $$;

-- create or replace garde les droits, mais on le redit : le trigger n'est
-- pas appelable via l'API.
revoke execute on function public.posts_before_insert()
from public, anon, authenticated;
