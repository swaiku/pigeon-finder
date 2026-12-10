= Introduction

Pigeon Finder est un réseau social autour des pigeons. On photographie ceux qu'on croise en ville et on publie la photo sur une carte partagée. Avant la publication, une IA qui tourne sur le téléphone compte les pigeons de la photo et les identifie. Chaque pigeon rapporte des points. La photo reste 24 h sur la carte, puis rejoint la galerie personnelle de l'utilisateur, le *Pigeondex*. Les autres joueurs peuvent liker une photo (un « roucoulement ») ou la signaler si elle ne montre pas de pigeon. Des classements comparent les scores autour de soi, dans sa ville, dans son pays et dans le monde.

Le projet a été réalisé dans le cadre du cours _Advanced Mobile Applications_ du MSE. Ce rapport présente surtout la *conception* de l'application : l'analyse des besoins, les choix d'interface, l'architecture du client Flutter, le backend Supabase et l'intégration du modèle de vision. Il se termine par un bilan qui compare le résultat au cahier des charges.

== Objectifs

- Rendre ludique une activité banale du quotidien urbain.
- Publier une photo en quelques secondes : ouvrir l'app, viser, valider.
- Garder une carte fiable grâce à deux filtres : l'IA avant la publication, les signalements après.

*Public cible :* étudiants et jeunes adultes en ville, joueurs occasionnels.

== Principe du jeu

+ *Photographier :* on prend un pigeon en photo. Chaque pigeon dans le cadre rapporte 10 points.
+ *24 h sur la carte :* la photo s'affiche sur la carte partagée pendant 24 h, avec un anneau qui montre le temps restant, puis elle reste dans le Pigeondex.
+ *Vérification :* l'IA compte les pigeons avant la publication. Si une photo sans pigeon passe quand même, 3 signalements distincts la masquent et retirent ses points.

== Technologies

#table(
  columns: (auto, 1fr),
  [Domaine], [Choix],
  [Client], [Flutter (Android, iOS), `flutter_bloc`, `go_router`, `get_it`],
  [Carte et capteurs], [`flutter_map` (tuiles OpenStreetMap), `geolocator`, `camera`],
  [Backend], [Supabase : Auth (code OTP par e-mail), PostgreSQL avec PostGIS, Storage, Edge Functions],
  [IA], [Deux modèles LiteRT (TensorFlow Lite) exécutés sur l'appareil, livrés par l'API `pigeon-api`. Ils viennent du projet _piaf_ du cours TSM_MachLeData (voir chapitre 6)],
  [Outillage], [GitHub Actions, pre-commit, bump-my-version, git-cliff],
)
