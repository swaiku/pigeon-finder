= Qualité et processus

== Tests

Le découpage en couches rend la logique testable sans téléphone ni serveur. Chaque ViewModel reçoit ses repositories à sa création, et les tests lui passent de faux repositories écrits à la main.

- *ViewModels* : un fichier de tests par Cubit ou Bloc, qui vérifie les états émis pour chaque action, en cas de succès comme d'erreur.
- *Domaine et widgets* : calcul du temps restant d'un post, rendu d'une épingle.
- *Données* : conversion des réponses de Supabase, file des retours, téléchargement et vérification des modèles.
- *IA* : étapes du pipeline et comparaison avec le script Python, sur l'ordinateur et sur un téléphone.

// TODO : ajouter le nombre de tests et la couverture (rapport lcov de la CI).

== Intégration continue

À chaque pull request et à chaque push sur `main` ou `develop`, GitHub Actions vérifie le formatage, lance l'analyse statique (en refusant aussi les simples avertissements), exécute les tests avec mesure de couverture et construit un APK de debug. À chaque fusion sur `main`, un second workflow crée le tag de version, construit l'APK signé et publie une release GitHub. Deux workflows surveillent les dépendances : l'un bloque une pull request qui ajoute une dépendance avec une faille grave, l'autre fusionne les mises à jour mineures de Dependabot quand la CI passe.

== Organisation du travail

- *Branches* : `main` ne contient que du code publié et `develop` sert à l'intégration. Chaque tâche a sa branche courte et passe par une pull request relue par l'autre membre.
- *Commits* : chaque message commence par un gitmoji. Des hooks vérifient le message et le format du code avant chaque commit, puis l'analyse et les tests avant chaque push.
- *Versions* : un outil incrémente le numéro de version et le journal des changements est régénéré à partir des gitmojis.
- *Base de données* : chaque changement du schéma Supabase est une migration SQL relue comme du code.

== Historique des versions

#table(
  columns: (auto, auto, 1fr),
  [Version], [Date], [Contenu principal],
  [v0.2.0], [02.11], [Premières fonctionnalités du MVP],
  [v0.3.x], [04.11], [Suite du MVP],
  [v0.4.x], [16.11], [Classement et profil],
  [v0.5.0], [24.11], [IA sur l'appareil, modèles livrés par pigeon-api, classement par distance],
  [v0.6.0], [07.12], [Likes et signalements finalisés, télémétrie, MVP terminé],
)

// TODO : préciser le contenu de v0.2 et v0.3 depuis CHANGELOG.md.
