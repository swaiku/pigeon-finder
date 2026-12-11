= Planning prévu et réalisé

La colonne « Réalisé » vient de l'historique Git. La semaine 4 commence le lundi 5 octobre 2026, jour du premier commit. Le travail sans commit (maquettes, rédaction) n'y figure pas.

// TODO : ajouter ce qui ne se voit pas dans Git (maquettes, personas, tests utilisateurs).

#table(
  columns: (auto, 1fr, 1fr),
  [Semaine], [Prévu], [Réalisé],
  [S4\ 05.10], [Repo, projet Flutter, Supabase, i18n, personas et scénarios. *Validation du cahier des charges*], [Repo et structure MVVM / Clean Architecture, logo, jetons du design system et premiers composants, CI, workflow de release, Dependabot, hooks pre-commit, routage de test],
  [S5\ 12.10], [Wireframes, design system, maquettes login, carte, viseur], [Aucun commit],
  [S6\ 19.10], [Maquettes détail, Pigeondex, profil. Authentification et navigation], [Carte complète avec des données de test : tuiles OSM, position en direct, épingles avec photo, clusters et carte de chaleur, feuille de détail avec signalement, traductions. Version v0.1.0],
  [S7\ 26.10], [Carte, géolocalisation, épingles avec anneau], [Refactorisation de la carte vers la Clean Architecture, convention des ViewModels, mise en place de Supabase],
  [S8\ 02.11], [Caméra, publication, upload], [Sécurisation de Supabase (RLS, photos, suppression de compte), connexion sans mot de passe par code, permission de localisation, caméra et publication, viseur aligné sur la maquette, APK signés. Versions v0.2.0 à v0.3.2],
  [S9\ 09.11], [Détail, likes, signalement, modération], [Pigeondex, descriptions des posts, passage à Flutter 3.50],
  [S10\ 16.11], [Points, expiration 24 h, Pigeondex, profil], [Version v0.4.0, corrections (écrans de connexion en français, hooks)],
  [S11\ 23.11], [Erreurs et cas limites, étude de faisabilité IA. *MVP*], [Classement par distance centré sur le dernier post, profil, IA sur l'appareil (comptage et espèces avant publication), modèles téléchargés depuis pigeon-api. Version v0.5.0],
  [S12\ 30.11], [Tests utilisateurs, intégration IA ou classements], [Aucun commit hors mises à jour de dépendances],
  [S13\ 07.12], [Nettoyage, tests, rapport, manuel, démo], [Likes et signalements enregistrés, déconnexion, score réel dans l'en-tête, télémétrie et retours « pas un pigeon » vers piaf, droits du rôle de service, rapport et cahier des charges en Typst. Version v0.6.0, MVP terminé],
  [S14\ 14.12], [Présentation finale], [À venir],
)

La carte a été développée plus tôt que prévu (S6 au lieu de S7), mais avec des données de test : le backend n'est arrivé qu'en S7 et S8. Les likes et signalements, prévus en S9, n'ont été enregistrés sur le serveur qu'en S13. Les classements et l'IA, prévus comme extensions conditionnelles en S12, ont été réalisés en S11.
