= Conception de l'interface

== Démarche

// TODO : décrire le passage wireframes -> maquettes haute fidélité (outil utilisé, retours obtenus).
Nous avons d'abord dessiné les wireframes des écrans clés (S5), puis les maquettes haute fidélité (S5 et S6), avant d'écrire le code des écrans. Le code suit les maquettes au travers d'un design system commun.

== Design system

Toutes les valeurs visuelles sont définies une seule fois dans `lib/core/theme/` et réutilisées partout. Aucun écran ne code une couleur ou un espacement en dur.

#table(
  columns: (auto, 1fr),
  [Élément], [Définition],
  [Couleurs (`app_colors.dart`)], [Palette inspirée de la ville et du pigeon : _night_ `#1F3A5F` (texte et fonds sombres), _pin_ `#EE3350` (épingles et action principale), _iridescent_ `#2E9C8F` (reflets du cou), _grain_ `#F6B93B`, et des fonds crème (_pavement_, _cream_, _paper_). Les couleurs d'état (succès, danger, avertissement) ont chacune un fond et une couleur de texte.],
  [Typographie (`app_typography.dart`)], [_Fredoka_ pour les titres (arrondie, ludique), _Nunito_ pour le texte courant, _JetBrains Mono_ pour les chiffres.],
  [Espacements (`app_spacing.dart`)], [Échelle nommée de 2 à 32 px (`xs`, `sm`, `md`, `lg`…), tailles d'icônes, d'avatars et rayons d'arrondi.],
  [Mouvement (`app_motion.dart`)], [Durées et courbes d'animation partagées.],
)

Les composants réutilisables sont préfixés `Pf` (Pigeon Finder) et se trouvent dans `lib/core/widgets/` : boutons, champs texte, champ OTP, cartes, puces, contrôle segmenté, barre de progression, bouton like, ligne de classement, états vides et d'erreur, avatar, photo. Un écran est ainsi surtout un assemblage de ces composants.

// TODO capture : planche du design system (palette + composants).

== Navigation

La navigation est déclarée dans `lib/core/router/app_router.dart` avec `go_router` :

- un *parcours d'onboarding* en cinq écrans : bienvenue, e-mail, code, pseudo, localisation ;
- un `ShellRoute` qui garde une *barre de navigation* en bas (`main_shell.dart`) autour de quatre onglets : Carte, Pigeondex, Classement, Profil ;
- la *caméra* en plein écran, hors de la barre, pour garder tout l'écran pour le viseur ;
- le *détail d'une photo* en feuille modale par-dessus la carte (`post_detail_sheet.dart`), pour que l'utilisateur ne perde pas sa position sur la carte.

Une seule règle de redirection protège l'application : sans session, l'utilisateur est renvoyé vers l'écran de bienvenue ; connecté mais sans pseudo (app fermée en plein onboarding), vers l'écran du pseudo. Tout l'onboarding partage un seul `OnboardingCubit`, fourni par un `ShellRoute` dédié.

== Écrans principaux

// TODO capture : onboarding (e-mail, code), carte, caméra avec résultat de l'IA, détail, Pigeondex, classement, profil.

#table(
  columns: (auto, 1fr),
  [Écran], [Choix de conception],
  [Carte], [Tuiles OpenStreetMap, épingles avec un anneau de temps restant, regroupement des épingles proches en clusters, point bleu pour l'utilisateur. Le nom de la ville visible s'affiche en en-tête.],
  [Caméra], [Viseur plein écran. Après la prise, la photo s'affiche avec un cadre autour de chaque oiseau détecté et son espèce. Un tap sur un cadre le marque « pas un pigeon ».],
  [Détail], [Auteur, heure, description, nombre de likes, bouton like et signalement. Le signalement passe par une feuille de confirmation.],
  [Pigeondex], [Galerie des photos de l'utilisateur, groupées par mois, par ville ou par points, avec un badge sur celles encore visibles sur la carte.],
  [Classement], [Contrôle segmenté : autour de moi (2 km), ville (20 km), pays, monde. La ligne de l'utilisateur est toujours affichée, avec l'écart au joueur juste devant.],
  [Profil], [Avatar, niveau et barre de progression, badges, score, nombre de photos et de likes.],
)

== Gamification

Deux mesures distinctes sont utilisées. Les *points* mesurent les pigeons trouvés et servent au classement. L'*XP* mesure l'engagement et sert aux niveaux.

- *Points :* 10 par pigeon publié, 1 par like reçu, retirés si la photo est masquée.
- *XP :* 20 par photo, 10 par jour actif, 2 par like donné. Dix niveaux, de _Fledgling_ (0 XP) à _Rooftop King_ (3000 XP), définis dans `lib/features/profile/domain/entities/level.dart`.
- *Badges* (`profile_badge.dart`) : 10 photos publiées, 25 likes donnés, 25 likes reçus, une photo avec 10 pigeons, une photo prise avant 7 h.

Séparer points et XP permet de récompenser un joueur régulier même s'il est loin dans le classement.
