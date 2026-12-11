#import "../template.typ": fit-width
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= Backend Supabase

== Principe : les règles du jeu vivent sur le serveur

Le client n'est pas digne de confiance. Une version modifiée de l'app pourrait s'attribuer des points ou relire des photos expirées. Toutes les règles qui touchent au score, à la modération et à la visibilité sont donc appliquées dans PostgreSQL, par des triggers, des fonctions et des politiques _Row Level Security_ (RLS). Le client insère des lignes et appelle des fonctions de lecture ; c'est la base qui décide de ce qu'il a le droit d'écrire et de voir.

Le schéma est versionné sous forme de migrations SQL, relues comme le reste du code. Les constantes du jeu y sont définies une seule fois : durée de vie d'un post (24 h), seuil de signalements (3), points par pigeon (10), points par like (1) et limite de publications (20 par heure).

== Architecture

#figure(
  fit-width(diagram(
    spacing: (12mm, 9mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 1), [*App Flutter*], fill: rgb("#FDE3E7"), name: <app>),
    node((2, 0), [*Auth*\ code par e-mail], fill: rgb("#FFF3D6"), name: <auth>),
    node((2, 1), [*PostgreSQL*\ tables, RLS, triggers,\ fonctions SQL, PostGIS], fill: rgb("#FFF3D6"), name: <db>),
    node((2, 2.2), [*Storage*\ `photos` (privé)\ `dataset` (service)], fill: rgb("#FFF3D6"), name: <st>),
    node((4, 1.6), [*Edge Function*\ `dataset-sync`], fill: rgb("#E4E9F2"), name: <sync>),
    node((0, 2.6), [*Edge Function*\ `delete-account`], fill: rgb("#E4E9F2"), name: <del>),
    edge(<app>, <auth>, "-|>", [connexion]),
    edge(<app>, <db>, "-|>", [insert, RPC]),
    edge(<app>, <st>, "-|>", [upload], label-side: right),
    edge(<app>, <del>, "-|>", [suppression\ du compte], label-side: right),
    edge(<del>, <db>, "-|>"),
    edge(<del>, <st>, "-|>"),
    edge(<db>, <sync>, "-|>", [webhook]),
    edge(<sync>, <st>, "-|>", [copie]),
  )),
  caption: [Services Supabase utilisés et leurs échanges],
)

L'application utilise quatre services de Supabase. *Auth* gère les comptes avec un code à usage unique envoyé par e-mail. *PostgreSQL* contient les données et toutes les règles du jeu. *Storage* garde les photos dans deux buckets : `photos`, privé, pour les photos publiées, et `dataset`, accessible au seul rôle de service, pour les photos données à l'entraînement du modèle. Deux *Edge Functions* traitent ce qui ne peut pas se faire en SQL : copier des fichiers entre buckets et supprimer un compte avec ses fichiers.

== Modèle de données

#figure(
  fit-width(diagram(
    spacing: (22mm, 12mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((1, 0), [*auth.users*], name: <users>),
    node((1, 1), [*profiles*\ pseudo, avatar,\ consentement], name: <profiles>),
    node((1, 2), [*posts*\ photo, description,\ position (PostGIS), ville, pays,\ nombre de pigeons, points, masqué], name: <posts>),
    node((0, 3), [*likes*\ (post, utilisateur)], name: <likes>),
    node((1, 3), [*reports*\ (post, utilisateur)], name: <reports>),
    node((2, 3), [*training_samples*\ nombre de pigeons, source], name: <samples>),
    edge(<users>, <profiles>, "-|>", [1:1]),
    edge(<profiles>, <posts>, "-|>", [1:n]),
    edge(<posts>, <likes>, "-|>"),
    edge(<posts>, <reports>, "-|>"),
    edge(<posts>, <samples>, "-|>", [0..1]),
  )),
  caption: [Tables principales et relations],
)

- La position d'un post est un point géographique PostGIS, indexé pour trouver vite les posts dans un rayon.
- Un like et un signalement ont pour clé le couple (post, utilisateur). Un joueur ne peut donc liker ou signaler un post qu'une fois, sans aucune vérification dans le code.
- Le nombre de pigeons est limité entre 1 et 10, la description à 280 caractères, le pseudo à 3 à 30 caractères alphanumériques, unique sans tenir compte de la casse.
- `training_samples` ne contient aucune donnée personnelle. C'est l'étiquette d'une photo donnée, avec l'accord de l'utilisateur, pour réentraîner le modèle.

== Publication d'une photo

#figure(
  fit-width(diagram(
    spacing: (14mm, 7mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 0), [1. Upload\ dans `photos`]),
    node((1, 0), [2. Insertion\ dans `posts`]),
    node((2, 0), [3. Trigger\ points, limite]),
    node((2, 1), [4. RLS\ propriétaire]),
    node((1, 1), [5. Signal\ « posts changés »]),
    node((0, 1), [6. Carte\ rechargée]),
    edge((0, 0), (1, 0), "-|>"),
    edge((1, 0), (2, 0), "-|>"),
    edge((2, 0), (2, 1), "-|>"),
    edge((2, 1), (1, 1), "-|>"),
    edge((1, 1), (0, 1), "-|>"),
  )),
  caption: [Étapes d'une publication],
)

L'app envoie d'abord la photo dans le dossier de l'utilisateur du bucket `photos`, puis insère le post. Avant l'insertion, un trigger écrase les champs que le client ne doit pas choisir (auteur, date, état masqué), calcule les points à partir du nombre de pigeons et refuse un 21#super[e] post dans l'heure. La politique RLS vérifie ensuite que le post est au nom de l'utilisateur et que sa photo est dans son propre dossier. Si l'insertion échoue, la photo déjà envoyée est réutilisée au prochain essai, sans nouvel envoi.

== Règles métier

/ Score : le score total ajoute 1 point par like reçu aux points des posts, et ignore les posts masqués.
/ Modération : au 3#super[e] signalement, un trigger masque le post. Il ne compte plus dans le score, et l'exemple d'entraînement associé est réétiqueté « 0 pigeon ».
/ Expiration : il n'y a pas de tâche planifiée. Toutes les lectures filtrent les posts de plus de 24 h : la politique RLS, celle du Storage et la fonction qui renvoie les posts autour d'un point. C'est plus simple qu'un nettoyage périodique et exact à la seconde. L'auteur garde ses posts dans son Pigeondex.
/ Classement : une fonction SQL calcule le même score pour quatre portées : 2 km, 20 km, pays et monde. Le centre est toujours le dernier post du joueur qui consulte, jamais une position envoyée par le client. Sinon, en interrogeant le classement depuis une grille de positions, on aurait pu retrouver où un joueur avait publié, même après 24 h.

== Sécurité

- Un utilisateur lit les posts visibles (non masqués et de moins de 24 h) et tous les siens.
- Il ne peut liker ou signaler que le post visible d'un autre joueur.
- Aucune fonction n'est exécutable sans être connecté.
- Le bucket `photos` n'accepte que des JPEG de 5 Mo au plus. Une photo n'est lisible que par son auteur, ou tant que son post est visible. La photo d'un post expiré ou masqué devient inaccessible, même avec son adresse.
- Le bucket `dataset` n'a aucune politique d'accès : seul le rôle de service peut y lire et y écrire.

== Edge Functions

`dataset-sync` est appelée par un webhook de la base, protégé par un secret, chaque fois qu'un exemple d'entraînement est créé ou supprimé. Elle copie la photo dans le bucket `dataset` ou l'en retire.

`delete-account` supprime le compte à la demande de l'utilisateur, depuis son profil. Elle termine d'abord les copies en attente, supprime l'utilisateur, ce qui efface en cascade son profil, ses posts, ses likes et ses signalements, puis efface ses photos. Si une étape échoue avant la suppression, rien n'est perdu et l'utilisateur peut réessayer.
