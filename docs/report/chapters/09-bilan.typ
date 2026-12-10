= Bilan

== Comparaison avec le cahier des charges

#table(
  columns: (1fr, auto),
  [Fonctionnalité], [État],
  [Authentification (e-mail et code OTP)], [Réalisé],
  [Carte des dernières 24 h, anneau de temps restant], [Réalisé],
  [Caméra, description, position GPS], [Réalisé],
  [Détail, likes, signalement], [Réalisé],
  [Points et modération communautaire], [Réalisé],
  [Expiration à 24 h], [Réalisé],
  [Pigeondex et profil], [Réalisé],
  [Français et anglais], [Réalisé],
  [Messages d'erreur], [Réalisé],
  [_Extension :_ classements], [Réalisé],
  [_Extension :_ niveaux et badges], [Réalisé],
  [_Extension :_ IA sur l'appareil], [Réalisé],
  [_Extension :_ notifications de proximité], [Non réalisé],
  [_Extension :_ mode sombre], [Non réalisé],
  [_Extension :_ Flutter Web], [Non réalisé],
)

== Écarts par rapport à la conception initiale

- *IA :* le cahier prévoyait un classifieur unique. Nous avons utilisé deux modèles (détecteur puis classifieur) issus du projet piaf, ce qui permet de compter les pigeons et non seulement de dire s'il y en a.
- *Contestation d'un refus :* prévue dans le cahier, elle a été remplacée par l'inverse : l'utilisateur retire les oiseaux qui ne sont pas des pigeons. Ses corrections alimentent l'amélioration du modèle.
- *Expiration :* le cahier envisageait un nettoyage planifié. Un filtre à la lecture suffit et ne peut pas être en retard.
- *Classements :* « quartier, ville, monde » est devenu « 2 km, 20 km, pays, monde », centrés sur le dernier post du joueur, pour ne pas révéler où les autres publient.
- *Cas d'usage :* la couche domaine n'a pas de classes de cas d'usage, qui auraient seulement relayé les appels aux repositories.

// TODO : ajouter les écarts de planning (voir annexe).

== Limites

- Un post compte au plus 10 pigeons (contrainte du schéma).
- Les copies du jeu de données survivent à la suppression du compte ; le texte de consentement doit le dire explicitement.
- Pas de publication hors ligne : sans réseau, la publication échoue avec un message.

== Suites possibles

- Notifications de proximité près d'un pigeon récemment publié.
- Mode sombre, à partir des jetons du design system.
- Réentraîner le modèle avec les retours des utilisateurs et le déployer via pigeon-api, sans nouvelle version de l'app.

// TODO : résultats des tests utilisateurs (SUS) et conclusion personnelle.
