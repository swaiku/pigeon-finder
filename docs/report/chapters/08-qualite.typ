= Qualité et processus

== Tests

Le découpage en couches rend la logique testable sans téléphone ni serveur : chaque ViewModel reçoit ses repositories par son constructeur, et les tests lui passent des fakes écrits à la main (`test/support/`).

#table(
  columns: (auto, 1fr),
  [Type], [Contenu],
  [ViewModels], [Un fichier par Cubit ou Bloc (onboarding, carte, publication, détail, Pigeondex, profil, classement) : états émis pour chaque action, succès et erreurs.],
  [Domaine et widgets], [Calcul du temps restant d'un post, rendu d'une épingle de la carte.],
  [Données], [Conversion des réponses Supabase, file de télémétrie, téléchargement et vérification des versions de modèles.],
  [IA], [Étapes du pipeline (redimensionnement, arrondis, recadrage) et parité avec le script Python, sur l'ordinateur et sur un téléphone.],
)

// TODO : ajouter le nombre de tests et la couverture (rapport lcov de la CI).

== Intégration continue

#table(
  columns: (auto, 1fr),
  [Workflow], [Rôle],
  [`ci.yml`], [À chaque PR et push sur `main` ou `develop` : formatage, `flutter analyze --fatal-infos`, tests avec couverture, puis APK de debug.],
  [`release.yml`], [À chaque merge sur `main` : crée le tag, construit l'APK signé et publie une GitHub Release.],
  [`dependency-review.yml`], [Bloque une PR qui ajoute une dépendance avec une faille grave.],
  [`dependabot-automerge.yml`], [Fusionne automatiquement les mises à jour mineures de Dependabot quand la CI passe.],
)

== Organisation du travail

- *Branches :* `main` ne contient que du code publié ; `develop` sert à l'intégration ; chaque tâche a sa branche courte (`feat/*`, `fix/*`) et passe par une pull request relue par l'autre membre.
- *Commits :* chaque message commence par un gitmoji. Des hooks pre-commit vérifient le format du message et du code avant le commit, puis l'analyse et les tests avant le push.
- *Versions :* `bump-my-version` incrémente la version et `git-cliff` régénère le `CHANGELOG.md` à partir des gitmojis.
- *Migrations :* chaque changement du schéma Supabase est une migration SQL versionnée et relue comme du code.

== Historique des versions

#table(
  columns: (auto, auto, 1fr),
  [Version], [Date], [Contenu principal],
  [v0.2.0], [02.11], [Premières fonctionnalités MVP],
  [v0.3.x], [04.11], [Suite du MVP],
  [v0.4.x], [16.11], [Classement et profil],
  [v0.5.0], [24.11], [IA sur l'appareil, modèles livrés par pigeon-api, classement par distance],
  [v0.6.0], [07.12], [Likes et signalements finalisés, télémétrie, MVP terminé],
)

// TODO : préciser le contenu de v0.2 et v0.3 depuis CHANGELOG.md.
