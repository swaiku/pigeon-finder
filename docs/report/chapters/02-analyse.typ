= Analyse des besoins

== Personas

// TODO : reprendre les personas définis en S4 (prénom, âge, contexte, motivation, frustration).
// Le squelette ci-dessous est une proposition à remplacer.

#table(
  columns: (auto, 1fr),
  [Persona], [Description],
  [_Étudiante en ville_], [Fait le trajet à pied entre la gare et l'école. Veut un jeu rapide qui ne demande pas d'effort. Abandonne une app si la publication prend plus de quelques secondes.],
  [_Joueur compétitif_], [Regarde son rang chaque jour et cherche les quartiers où il y a beaucoup de pigeons. A besoin de classements justes et d'une carte sans triche.],
)

== Scénarios d'usage

+ *Première ouverture :* l'utilisateur entre son e-mail, reçoit un code à 6 chiffres, choisit un pseudo, puis autorise la localisation. Il arrive sur la carte centrée sur sa position.
+ *Publication :* il ouvre la caméra, prend la photo, l'IA affiche les oiseaux trouvés avec leur espèce. Il retire d'un tap un oiseau qui n'est pas un pigeon, ajoute une description et publie. La carte se met à jour.
+ *Exploration :* il parcourt la carte, ouvre une épingle, like la photo ou la signale.
+ *Progression :* il consulte son profil (niveau, badges, score), son Pigeondex et son rang.

== Contexte et capteurs

Le cours demande de tenir compte du contexte de l'utilisateur et d'utiliser au moins un capteur.

#table(
  columns: (auto, 1fr),
  [Capteur / contexte], [Usage dans l'application],
  [*Caméra*], [Prise de la photo, puis analyse de l'image par les modèles sur l'appareil.],
  [*GPS*], [Position de la photo, centrage de la carte, suivi de la position de l'utilisateur. Le géocodage inverse donne la ville, la région et le pays, qui servent aux classements.],
  [*Heure*], [Expiration à 24 h, anneau de temps restant sur chaque épingle, badge « lève-tôt » pour une photo prise avant 7 h.],
  [*Réseau*], [Messages d'erreur dédiés en cas d'absence de réseau. La télémétrie de l'IA attend dans une file locale tant que le téléphone est hors ligne.],
)

== Périmètre

Le MVP du cahier des charges comprend l'authentification, la carte des dernières 24 h, la caméra, le détail d'une photo, les points, la modération communautaire, le Pigeondex, le profil, le français et l'anglais, et la gestion des erreurs. Les extensions prévues étaient les classements, les niveaux et badges, l'IA sur l'appareil, les notifications de proximité, le mode sombre et une version Web. Le chat, les amis, les modérateurs dédiés et la monétisation sont hors périmètre.
