#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= Backend Supabase

== Principe : les règles du jeu vivent sur le serveur

Le client n'est pas digne de confiance : une version modifiée de l'app pourrait s'attribuer des points ou relire des photos expirées. Toutes les règles qui touchent au score, à la modération et à la visibilité sont donc appliquées dans PostgreSQL, par des triggers, des fonctions et des politiques _Row Level Security_ (RLS). Le client se contente d'insérer des lignes et d'appeler des fonctions de lecture.

Le schéma est versionné sous forme de migrations SQL dans `supabase/migrations/`. Les constantes du jeu y sont définies une seule fois, comme fonctions SQL :

#table(
  columns: (auto, auto, 1fr),
  [Fonction], [Valeur], [Rôle],
  [`post_lifetime()`], [24 h], [Durée de visibilité d'un post],
  [`report_threshold()`], [3], [Signalements avant masquage],
  [`points_per_pigeon()`], [10], [Points par pigeon publié],
  [`points_per_like()`], [1], [Points par like reçu],
  [`max_posts_per_hour()`], [20], [Limite anti-spam],
)

== Modèle de données

#figure(
  diagram(
    spacing: (22mm, 12mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((1, 0), [*auth.users*], name: <users>),
    node((1, 1), [*profiles*\ username, avatar_path,\ training_consent_at], name: <profiles>),
    node((1, 2), [*posts*\ photo_path, description,\ location (PostGIS), city, country,\ pigeon_count, points, hidden_at], name: <posts>),
    node((0, 3), [*likes*\ (post_id, user_id)], name: <likes>),
    node((1, 3), [*reports*\ (post_id, user_id)], name: <reports>),
    node((2, 3), [*training_samples*\ pigeon_count, label_source], name: <samples>),
    edge(<users>, <profiles>, "-|>", [1:1]),
    edge(<profiles>, <posts>, "-|>", [1:n]),
    edge(<posts>, <likes>, "-|>"),
    edge(<posts>, <reports>, "-|>"),
    edge(<posts>, <samples>, "-|>", [0..1]),
  ),
  caption: [Tables principales et relations],
)

- `posts.location` est un `geography(Point)` PostGIS indexé en GiST, pour chercher rapidement les posts dans un rayon.
- `likes` et `reports` ont pour clé primaire `(post_id, user_id)` : un utilisateur ne peut liker ou signaler un post qu'une fois, par construction.
- `pigeon_count` est contraint entre 1 et 10, la description à 280 caractères, le pseudo à 3–30 caractères alphanumériques et unique sans tenir compte de la casse.
- `training_samples` ne contient aucune donnée personnelle : c'est l'étiquette d'une photo donnée pour réentraîner le modèle, avec l'accord de l'utilisateur.

== Règles métier

#set terms(separator: [ : ])

/ Score: le trigger `posts_before_insert` écrase les champs sensibles envoyés par le client (`user_id`, `created_at`, `hidden_at`) et calcule `points = pigeon_count × 10`. Le score total (`my_score()`) ajoute 1 point par like reçu et ignore les posts masqués.
/ Anti-spam: le même trigger refuse un 21#super[e] post dans l'heure (`rate_limit_exceeded`), que le client traduit en message.
/ Modération: `reports_after_insert` masque le post au 3#super[e] signalement (`hidden_at`). Le post masqué ne compte plus dans le score et son exemple d'entraînement est réétiqueté « 0 pigeon ».
/ Expiration: il n'y a pas de tâche planifiée. Un post expire parce que toutes les lectures filtrent `created_at > now() - post_lifetime()`. Le filtre est dans la politique RLS, dans la politique de Storage et dans `posts_around`. C'est plus simple qu'un cron et toujours exact à la seconde ; l'auteur garde ses posts dans le Pigeondex.
/ Classement: `leaderboard(scope)` calcule le même score que `my_score()` pour : autour de moi (2 km), ville (20 km), pays, monde. Le centre est toujours le dernier post de l'appelant et non une position envoyée par le client : sinon, en interrogeant une grille de positions, on aurait pu retrouver où un joueur avait publié, même après 24 h.

== Sécurité (RLS et Storage)

- Un utilisateur lit les posts visibles (non masqués et de moins de 24 h) et tous les siens. Il ne peut insérer que des posts à son nom, dont la photo est dans son propre dossier de Storage.
- Liker ou signaler n'est possible que sur un post visible d'un autre utilisateur.
- Les fonctions ne sont jamais exécutables par le rôle anonyme.
- Le bucket `photos` est privé (JPEG, 5 Mo max). Une photo n'est lisible que par son auteur ou tant que son post est visible : la photo d'un post expiré ou masqué devient inaccessible, même avec son URL.
- Le bucket `dataset` n'a aucune politique : seul le rôle de service y accède.

== Edge Functions

#table(
  columns: (auto, 1fr),
  [Fonction], [Rôle],
  [`dataset-sync`], [Appelée par un webhook protégé par un secret quand un exemple d'entraînement est créé ou supprimé. Elle copie la photo dans le bucket `dataset` ou l'en retire.],
  [`delete-account`], [Suppression du compte demandée depuis le profil. Elle termine les copies en attente, supprime l'utilisateur (la cascade SQL efface profil, posts, likes et signalements), puis efface ses photos du Storage. Si une étape échoue avant la suppression, rien n'est perdu et le client peut réessayer.],
)
