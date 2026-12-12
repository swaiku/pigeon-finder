-- Les règles d'accès qui protègent les données et le classement.
-- Lancer avec : supabase test db
begin;
create extension if not exists pgtap with schema extensions;
select plan(9);

-- ── Joueurs ─────────────────────────────────────────────────────
insert into auth.users (id, email, raw_user_meta_data)
select id::uuid, name || '@test.local', jsonb_build_object('username', name)
from (values
  ('00000000-0000-0000-0000-00000000000a', 'alice'),
  ('00000000-0000-0000-0000-00000000000b', 'bob'),
  ('00000000-0000-0000-0000-00000000000c', 'carol'),
  ('00000000-0000-0000-0000-00000000000d', 'dave')
) as u(id, name);

-- Agit comme l'utilisateur [id], comme le ferait son JWT.
create function pg_temp.act_as(id text) returns void language sql as $$
  select set_config('request.jwt.claims',
                    json_build_object('sub', id, 'role', 'authenticated')::text,
                    true);
  set local role authenticated;
$$;

create function pg_temp.post_sql(folder text, n int default 1) returns text
language sql as $$
  select format(
    'insert into public.posts (photo_path, location, pigeon_count) '
    'select %L || ''/'' || gen_random_uuid() || ''.jpg'', '
    '''SRID=4326;POINT(6.63 46.52)'', 1 from generate_series(1, %s)',
    folder, n);
$$;

-- ── Posts ───────────────────────────────────────────────────────
select pg_temp.act_as('00000000-0000-0000-0000-00000000000a');

select throws_ok(
  pg_temp.post_sql('00000000-0000-0000-0000-00000000000b'),
  '42501', null,
  'personne ne publie une photo du dossier d''un autre'
);

select lives_ok(
  pg_temp.post_sql('00000000-0000-0000-0000-00000000000a'),
  'on publie une photo de son propre dossier'
);

select is(
  (select points from public.posts limit 1), 10,
  'les points sont calculés par le serveur'
);

-- ── Likes ───────────────────────────────────────────────────────
select throws_ok(
  'insert into public.likes (post_id) select id from public.posts',
  '42501', null,
  'on ne like pas son propre post'
);

select pg_temp.act_as('00000000-0000-0000-0000-00000000000b');
select lives_ok(
  'insert into public.likes (post_id) select id from public.posts',
  'on like le post d''un autre'
);

-- ── Signalements : masqué au 3e ─────────────────────────────────
insert into public.reports (post_id) select id from public.posts;
select pg_temp.act_as('00000000-0000-0000-0000-00000000000c');
insert into public.reports (post_id) select id from public.posts;
select pg_temp.act_as('00000000-0000-0000-0000-00000000000d');
insert into public.reports (post_id) select id from public.posts;

select is_empty(
  'select id from public.posts',
  'un post signalé 3 fois disparaît pour les autres'
);

select pg_temp.act_as('00000000-0000-0000-0000-00000000000a');
select isnt_empty(
  'select id from public.posts where hidden_at is not null',
  'son auteur le voit encore, masqué'
);

-- ── Limite de posts par heure ───────────────────────────────────
-- Alice a déjà 1 post : 19 de plus atteignent la limite de 20.
select lives_ok(
  pg_temp.post_sql('00000000-0000-0000-0000-00000000000a', 19),
  'on publie jusqu''à la limite'
);

select throws_ok(
  pg_temp.post_sql('00000000-0000-0000-0000-00000000000a'),
  'P0001', 'rate_limit_exceeded',
  'le post suivant est refusé'
);

select * from finish();
rollback;
