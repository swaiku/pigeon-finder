#import "../template.typ": fit-width
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= Architecture

== Vue d'ensemble

#figure(
  fit-width(diagram(
    spacing: (16mm, 10mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 0), [*App Flutter*\ Android, iOS], fill: rgb("#FDE3E7"), name: <app>),
    node((0, 1.3), [Modèles LiteRT\ (sur l'appareil)], fill: rgb("#DDF1EC"), name: <ml>),
    node((2, 0), [*Supabase*\ Auth, PostgreSQL + PostGIS,\ Storage, Edge Functions], fill: rgb("#FFF3D6"), name: <sb>),
    node((2, 1.3), [*pigeon-api* (piaf)\ versions des modèles,\ télémétrie, retours], fill: rgb("#E4E9F2"), name: <api>),
    node((-1.4, 0), [Capteurs\ caméra, GPS], stroke: (dash: "dashed"), name: <sens>),
    node((1, -1), [Tuiles\ OpenStreetMap], stroke: (dash: "dashed"), name: <osm>),
    edge(<sens>, <app>, "-|>"),
    edge(<app>, <ml>, "<|-|>", [inférence], label-side: left),
    edge(<app>, <sb>, "<|-|>", [comptes, posts, photos]),
    edge(<app>, <api>, "<|-|>", [modèles, retours], label-side: left),
    edge(<app>, <osm>, "<|-", bend: 20deg),
  )),
  caption: [Composants du système et échanges principaux],
)

Le système a trois parties. L'application Flutter porte l'interface, les capteurs et l'inférence. Supabase porte tout ce qui est partagé entre joueurs : comptes, posts, photos, likes, signalements et classements. L'API `pigeon-api` du projet _piaf_ fournit les modèles de vision et reçoit les retours des utilisateurs sur leurs prédictions.

Ce qui doit être juste pour tous les joueurs se calcule sur le serveur, et ce qui doit être rapide se fait sur le téléphone. Le score, la modération et l'expiration sont donc côté Supabase (chapitre 5), l'analyse de la photo côté téléphone (chapitre 6).

== Client : MVVM et Clean Architecture

Le client suit le modèle MVVM, organisé selon la Clean Architecture et découpé par fonctionnalité : authentification, carte, publication, détail, Pigeondex, profil, classement, détection et télémétrie. Chaque fonctionnalité a trois couches :

- *présentation* : pages, widgets et ViewModel ;
- *domaine* : entités et contrats de repositories, en Dart pur, sans Flutter ni Supabase ;
- *données* : sources de données (Supabase, GPS, géocodage, modèles) et implémentations des repositories.

#figure(
  fit-width(diagram(
    spacing: (14mm, 9mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 0), [*Présentation*\ pages, widgets, Cubit / Bloc], fill: rgb("#FDE3E7")),
    node((1, 1), [*Domaine*\ entités, contrats de repositories], fill: rgb("#DDF1EC")),
    node((2, 0), [*Données*\ sources, implémentations], fill: rgb("#FFF3D6")),
    node((2, 2), [Supabase, GPS, LiteRT, pigeon-api], stroke: (dash: "dashed")),
    edge((0, 0), (1, 1), "-|>", [dépend de], label-side: right),
    edge((2, 0), (1, 1), "-|>", [implémente], label-side: left),
    edge((2, 0), (2, 2), "-|>"),
  )),
  caption: [Couches d'une fonctionnalité et sens des dépendances],
)

Les dépendances pointent vers le domaine. La présentation et les données dépendent de lui, jamais l'inverse. On peut donc remplacer Supabase ou le modèle de vision sans toucher aux écrans, et tester un ViewModel sans réseau ni téléphone.

#table(
  columns: (auto, 1fr),
  [Rôle MVVM], [Réalisation],
  [Modèle], [Entités du domaine (un post de la carte, un profil, un résultat de détection) et repositories.],
  [Vue], [Pages et widgets. Ils affichent l'état et transmettent les actions, sans règle métier.],
  [ViewModel], [Un Cubit ou un Bloc qui expose un état immuable et ne contient aucun widget.],
)

La couche domaine n'a pas de classes de cas d'usage. Les nôtres n'auraient fait que relayer un appel au repository, et les ViewModels appellent donc directement les contrats du domaine. Une règle métier qui toucherait plusieurs repositories serait le bon moment d'en ajouter un.

== Cubit ou Bloc

Nous avons choisi un *Cubit*, plus simple, pour la plupart des écrans : onboarding, publication, détail, Pigeondex, profil et classement. La carte utilise un *Bloc*, parce qu'elle doit contrôler le rythme de ses événements. Quand l'utilisateur déplace la carte, on attend qu'il s'arrête avant de chercher le nom de la ville, et un nouveau déplacement annule la recherche en cours. Le suivi GPS et le rafraîchissement des posts suivent la même règle, et une horloge fait tourner les anneaux de temps restant.

== Injection de dépendances et communication

Les sources de données et les repositories sont créés une seule fois au démarrage. Les ViewModels sont créés à la demande par le routeur, au moment où l'écran s'ouvre. Dans les tests, les repositories sont remplacés par de faux repositories écrits à la main.

Après une publication, la carte doit se rafraîchir. Pour éviter que les fonctionnalités de publication et de carte dépendent l'une de l'autre, un petit bus d'événements partagé émet un signal à chaque changement de posts, et la carte l'écoute.

Les adresses et les clés de Supabase et de `pigeon-api` sont injectées à la compilation. Aucun secret n'est versionné ; en intégration continue, ils viennent des secrets GitHub.
