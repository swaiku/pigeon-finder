= Bilan

== Comparaison avec le cahier des charges

#table(
  columns: (1fr, auto),
  [Fonctionnalité], [État],
  [Authentification (e-mail et code)], [Réalisé],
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
  [_Option :_ publications hors ligne], [Non réalisé],
)

Tout le MVP est réalisé, ainsi que trois des six extensions.

== Écarts par rapport à la conception initiale

- *IA.* Le cahier prévoyait un classifieur unique. Nous avons utilisé deux modèles issus du projet piaf, un détecteur puis un classifieur, ce qui permet de compter les pigeons au lieu de seulement dire s'il y en a.
- *Contestation d'un refus.* Prévue dans le cahier et dessinée dans les maquettes, elle a été remplacée par la correction inverse : l'utilisateur retire les oiseaux qui ne sont pas des pigeons. Ses corrections servent à améliorer le modèle.
- *Expiration.* Le cahier envisageait un nettoyage planifié. Un filtre appliqué à chaque lecture suffit et ne peut pas être en retard.
- *Classements.* « Quartier, ville, monde » est devenu « 2 km, 20 km, pays, monde », centré sur le dernier post du joueur, pour ne pas révéler où les autres publient.
- *Cas d'usage.* La couche domaine n'a pas de classes de cas d'usage, qui n'auraient fait que relayer les appels aux repositories.

// TODO : ajouter les écarts de planning (voir annexe).

== Limites

- Un post compte au plus 10 pigeons, à cause d'une contrainte du schéma.
- Les copies données au jeu d'entraînement restent après la suppression du compte. Le texte de consentement doit le dire explicitement.
- Sans réseau, la publication échoue avec un message au lieu d'attendre dans une file.

== Suites possibles

- Notifications de proximité près d'un pigeon récemment publié.
- Mode sombre, à partir des valeurs du design system.
- Réentraîner le modèle avec les retours des utilisateurs et le déployer par `pigeon-api`, sans nouvelle version de l'app.

// TODO : résultats des tests utilisateurs (SUS) et conclusion personnelle.
