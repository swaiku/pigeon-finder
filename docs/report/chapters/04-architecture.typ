#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= Architecture du client

== MVVM et Clean Architecture

Le client suit le modèle MVVM, organisé selon la Clean Architecture et découpé par fonctionnalité. Chaque fonctionnalité (`auth`, `map`, `post`, `post_detail`, `pigeondex`, `profile`, `ranking`, `detection`, `telemetry`) a trois couches :

- *présentation :* pages, widgets et ViewModel ;
- *domaine :* entités et contrats de repositories, en Dart pur, sans Flutter ni Supabase ;
- *données :* sources de données (Supabase, GPS, géocodage, modèles IA) et implémentations des repositories.

Les dépendances pointent vers le domaine : la présentation et les données dépendent du domaine, jamais l'inverse.

#figure(
  diagram(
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
  ),
  caption: [Couches d'une fonctionnalité et sens des dépendances],
)

#table(
  columns: (auto, 1fr),
  [Rôle MVVM], [Réalisation],
  [Modèle], [Entités du domaine (`MapPost`, `Profile`, `DetectionResult`…) et repositories.],
  [Vue], [Pages et widgets. Ils affichent l'état et transmettent les actions, sans règle métier.],
  [ViewModel], [Une classe `flutter_bloc` qui expose un état immuable (`Equatable`) et ne contient aucun widget.],
)

*Choix assumé :* les dossiers `usecases/` sont vides. Nos cas d'usage auraient seulement relayé un appel au repository. Les ViewModels appellent donc directement les contrats du domaine. Une règle métier qui concerne plusieurs repositories serait le moment d'ajouter un cas d'usage.

== Cubit ou Bloc

- Un *Cubit* (des méthodes) pour les fonctionnalités simples : onboarding, publication, détail, Pigeondex, profil, classement.
- Un *Bloc* (des événements) quand il faut transformer le flux d'événements. C'est le cas de la carte (`map_bloc.dart`) : quand la caméra bouge, l'événement passe par un `debounce` puis par `restartable`, qui annule le géocodage encore en cours. Le suivi GPS et le rafraîchissement des posts utilisent aussi `restartable`, et une horloge fait tourner les anneaux de temps restant.

== Injection de dépendances

`get_it` est configuré dans `lib/core/di/injection.dart`. Les data sources et repositories sont des singletons ; les Cubits et Blocs sont créés à la demande par le routeur. Les tests remplacent les repositories par des fakes écrits à la main (`test/support/`).

Pour que la carte se rafraîchisse après une publication sans que les fonctionnalités `post` et `map` s'importent l'une l'autre, un petit bus d'événements partagé (`lib/core/events/posts_changes.dart`) émet un signal à chaque changement.

== Arborescence

```
lib/
├── core/        config, di, error, events, router, theme, widgets
├── features/
│   └── <feature>/
│       ├── data/          datasources, models, repositories
│       ├── domain/        entities, repositories
│       └── presentation/  bloc, pages, widgets
└── l10n/        traductions FR / EN
```

== Configuration et secrets

Les URL et clés (Supabase, pigeon-api) sont injectées à la compilation avec `--dart-define` et lues dans `lib/core/config/env.dart`. Aucun secret n'est versionné ; en CI, ils viennent des secrets GitHub.
