= Introduction

Pigeon Finder est un réseau social autour des pigeons. On photographie ceux qu'on croise en ville et on publie la photo sur une carte partagée. Avant la publication, une IA qui tourne sur le téléphone compte les pigeons de la photo et identifie leur espèce. Chaque pigeon rapporte des points. La photo reste 24 h sur la carte, puis rejoint la galerie personnelle de l'utilisateur, le *Pigeondex*. Les autres joueurs peuvent liker une photo (un « roucoulement ») ou la signaler si elle ne montre pas de pigeon. Des classements comparent les scores autour de soi, dans sa ville, dans son pays et dans le monde.

Le projet a été réalisé dans le cadre du cours _Advanced Mobile Applications_ du MSE. Ce rapport décrit surtout notre démarche et la conception de l'application : l'analyse des besoins, les maquettes, l'architecture du client Flutter, le backend Supabase et l'intégration du modèle de vision. Le code n'y apparaît que lorsqu'il explique un choix. Le dernier chapitre compare le résultat au cahier des charges.

== Objectifs

Le cahier des charges fixait trois objectifs :

- rendre ludique une activité banale du quotidien urbain ;
- publier une photo en quelques secondes : ouvrir l'app, viser, valider ;
- garder une carte fiable avec deux filtres, l'IA avant la publication et les signalements de la communauté après.

Le public visé est celui des étudiants et des jeunes adultes qui vivent en ville et jouent de façon occasionnelle.

== Principe du jeu

+ On prend un pigeon en photo. Chaque pigeon dans le cadre rapporte 10 points.
+ La photo s'affiche sur la carte partagée pendant 24 h, avec un anneau qui montre le temps restant. Elle reste ensuite dans le Pigeondex.
+ L'IA compte les pigeons avant la publication. Si une photo sans pigeon passe quand même, 3 signalements de joueurs différents la masquent et retirent ses points.

== Technologies

#table(
  columns: (auto, 1fr),
  [Domaine], [Choix],
  [Client], [Flutter (Android, iOS), avec `flutter_bloc` pour l'état, `go_router` pour la navigation et `get_it` pour l'injection de dépendances],
  [Carte et capteurs], [`flutter_map` avec les tuiles OpenStreetMap, `geolocator`, `camera`],
  [Backend], [Supabase : Auth (code à usage unique par e-mail), PostgreSQL avec PostGIS, Storage, Edge Functions],
  [IA], [Deux modèles LiteRT (TensorFlow Lite) exécutés sur l'appareil et livrés par l'API `pigeon-api` du projet _piaf_ (chapitre 6)],
  [Maquettes], [Penpot],
  [Outillage], [GitHub Actions, pre-commit, bump-my-version, git-cliff],
)
