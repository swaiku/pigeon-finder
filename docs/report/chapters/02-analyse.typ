= Analyse des besoins

== Personas

// TODO : reprendre les personas définis en S4 (prénom, âge, contexte, motivation, frustration).
// Le squelette ci-dessous est une proposition à remplacer.

Nous sommes partis de deux profils de joueurs, qui tirent la conception dans deux directions.

#table(
  columns: (auto, 1fr),
  [Persona], [Description],
  [_Étudiante en ville_], [Fait le trajet à pied entre la gare et l'école. Veut un jeu rapide qui ne demande pas d'effort. Abandonne une app si la publication prend plus de quelques secondes.],
  [_Joueur compétitif_], [Regarde son rang chaque jour et cherche les quartiers où il y a beaucoup de pigeons. A besoin de classements justes et d'une carte sans triche.],
)

La première impose un parcours de publication très court : un bouton central toujours visible, aucune saisie obligatoire, pas de mot de passe. Le second impose que le score soit calculé par le serveur et que les photos sans pigeon soient retirées, sans quoi le classement perd son sens.

== Scénarios d'usage

+ *Première ouverture.* L'utilisateur entre son e-mail, reçoit un code à 6 chiffres, choisit un pseudo, puis autorise la localisation. Il arrive sur la carte centrée sur sa position.
+ *Publication.* Il ouvre la caméra et prend la photo. L'IA encadre les oiseaux trouvés et affiche leur espèce. Il retire d'une touche un oiseau qui n'est pas un pigeon, ajoute une description s'il le souhaite et publie. La carte se met à jour.
+ *Exploration.* Il parcourt la carte, ouvre une épingle, like la photo ou la signale.
+ *Progression.* Il consulte son profil (niveau, badges, score), son Pigeondex et son rang.

Ces quatre scénarios ont servi de fil conducteur pour les maquettes : chaque écran dessiné correspond à une étape de l'un d'eux.

== Contexte et capteurs

Le cours demande de tenir compte du contexte de l'utilisateur et d'utiliser au moins un capteur.

#table(
  columns: (auto, 1fr),
  [Capteur ou contexte], [Usage dans l'application],
  [Caméra], [Prise de la photo, puis analyse de l'image par les modèles sur l'appareil.],
  [GPS], [Position de la photo, centrage de la carte et suivi de l'utilisateur. Le géocodage inverse donne la ville, la région et le pays, qui servent aux classements.],
  [Heure], [Expiration à 24 h, anneau de temps restant sur chaque épingle, badge « lève-tôt » pour une photo prise avant 7 h.],
  [Réseau], [Messages d'erreur dédiés sans connexion. Les retours envoyés au modèle attendent dans une file locale tant que le téléphone est hors ligne.],
)

== Périmètre

Le MVP du cahier des charges comprenait l'authentification, la carte des dernières 24 h, la caméra, le détail d'une photo, les points, la modération communautaire, le Pigeondex, le profil, le français et l'anglais, et la gestion des erreurs. Les extensions prévues étaient les classements, les niveaux et badges, l'IA sur l'appareil, les notifications de proximité, le mode sombre et une version Web. Le chat, les amis, les modérateurs dédiés et la monétisation étaient hors périmètre.

== Démarche de projet

Le planning du cahier des charges suivait trois phases. Les semaines 4 à 6 étaient consacrées à la conception : personas, scénarios, wireframes, design system et maquettes haute fidélité. Nous avons finalement sauté les wireframes pour passer directement aux maquettes (chapitre 3). Le code des écrans ne commençait qu'une fois les maquettes validées. Les semaines 7 à 11 construisaient le MVP, une fonctionnalité par semaine. Les semaines 12 et 13 devaient servir aux tests utilisateurs et à l'IA, dont l'intégration dépendait d'une étude de faisabilité.

Le travail était réparti par fonctionnalité, chacun portant une partie du backend et des écrans. Toute modification passait par une pull request relue par l'autre membre (chapitre 8). L'annexe compare le planning prévu et le planning réalisé.
