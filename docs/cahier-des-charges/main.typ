#import "template.typ": *

// Take a look at the file `template.typ` in the file panel
// to customize this template and discover how it works.
#show: project.with(
  title: "Cahier des charges - Pigeon Finder",
  course-name: "Advanced Mobile Applications",
  authors: (
    "Prin Jeremy",
    "Strefeler Michael"
  ),
  class: "MSE Data Science",
  years: "26-27",
  version: "v0.1"
)

#set text(lang: "fr")

= Description

Pigeon Finder est un réseau social autour des pigeons. On photographie ceux qu'on croise en ville et on publie la photo sur une carte partagée. Une IA tourne sur le téléphone et vérifie qu'il y a bien un pigeon avant la publication, puis la photo rapporte des points. Elle reste 24 h sur la carte, puis rejoint la galerie personnelle de l'utilisateur, le *Pigeondex*. Les autres utilisateurs signalent les photos sans pigeon, et des classements comparent les scores.

= Objectifs et public cible

- Rendre ludique une activité banale du quotidien urbain.
- Publier une photo en quelques secondes : ouvrir l'app, viser, valider.
- Garder une carte fiable avec deux filtres : l'IA avant la publication, les signalements après.
- *Public cible :* étudiants et jeunes adultes en ville, joueurs occasionnels.

= Principe du jeu

+ *Photographier :* on croise un pigeon, on le prend en photo. Chaque pigeon dans le cadre rapporte des points.
+ *24 h sur la carte :* la photo s'affiche sur la carte partagée pendant 24 h, puis reste dans le Pigeondex.
+ *Vérification :* l'IA contrôle la photo. Si une photo sans pigeon passe quand même, 3 signalements distincts la font disparaître.

= Aspects « context-aware » et capteurs

Le cours demande de tenir compte du contexte de l'utilisateur et d'utiliser au moins un capteur.

#table(
  columns: (auto, 1fr),
  [Capteur / contexte], [Usage],
  [*Caméra*], [Prise de la photo avec viseur, analyse de l'image par l'IA],
  [*GPS*], [Position de la photo, centrage de la carte sur l'utilisateur, quartier utilisé pour les classements],
  [*Heure*], [Expiration après 24 h, anneau de temps restant sur chaque épingle],
  [*Position*], [Notification ou bonus de points près d'un pigeon récemment publié],
  [*Connectivité (optionnel)*], [Mode hors ligne : les publications attendent dans une file d'attente],
)

= Fonctionnalités

== Obligatoires (MVP)

+ *Authentification :* création de compte, login, logout (Supabase Auth ou équivalent).
+ *Carte principale :* photos des dernières 24 h, zoom +/-, centrage sur la position actuelle. Chaque épingle a un anneau qui montre le temps restant avant expiration.
+ *Prise de photo :* caméra avec viseur, description, position GPS ajoutée automatiquement.
+ *Détail d'une photo :* auteur, heure, description, likes, bouton « Signaler : ce n'est pas un pigeon ».
+ *Points :* à la publication, selon le nombre de pigeons détectés. Bonus par like, malus si la photo est invalidée.
+ *Modération communautaire :* à 3 signalements distincts, la photo est masquée et les points sont retirés. Chaque utilisateur ne peut signaler une photo qu'une fois.
+ *Expiration* des photos après 24 h sur la carte (filtre à la lecture et/ou nettoyage côté serveur).
+ *Pigeondex :* galerie de toutes les photos validées de l'utilisateur, classées par mois et triables. Un badge marque celles qui sont encore sur la carte.
+ *Profil :* nombre de photos, likes reçus, score total, accès au Pigeondex.
+ *Internationalisation (i18n Flutter) :* français et anglais.
+ *Erreurs et exceptions :* permission caméra ou GPS refusée, réseau absent, upload échoué, GPS indisponible, modèle IA en échec. Dans chaque cas, un message clair pour l'utilisateur.

== Extensions (si le temps le permet)

- *Classements* par quartier, ville et monde, sur des saisons d'un mois.
- *Niveaux, série de jours et badges* sur le profil.
- *Vérification par IA sur l'appareil :* analyse avant publication (TensorFlow Lite). Si c'est un pigeon, l'app affiche « Pigeon confirmé » avec le taux de confiance et le nombre de pigeons détectés. Sinon elle affiche « Refusé » avec l'espèce détectée. L'utilisateur peut contester un refus.
- Notification de proximité.
- Mode sombre.
- Version Flutter Web.

== Hors périmètre

Chat entre utilisateurs, amis, modérateur dédié, monétisation.

= Architecture technique envisagée

- *Frontend :* Flutter, organisé en MVVM. Le rôle de ViewModel est tenu par des BLoC (ou Cubit) : la vue envoie des événements, le BLoC expose un état, la vue se reconstruit.
- *Couches (Clean Architecture) :*
  - _Présentation :_ vues, widgets et BLoC.
  - _Domaine :_ entités, cas d'usage (publier une photo, signaler, liker) et interfaces de repositories, en Dart pur.
  - _Données :_ implémentations des repositories et sources de données (Supabase, caméra, GPS, modèle IA).
- *Backend :* Supabase (Auth, base PostgreSQL, Storage pour les images). L'expiration à 24 h se fait par filtre à la lecture, avec un nettoyage planifié côté base.
- *Modèle IA :* classifieur pré-entraîné, adapté ou réentraîné pour distinguer les pigeons des autres oiseaux, exécuté sur l'appareil.
- *Données principales :* `users` (score, compteurs) et `posts` (image, position, timestamp, auteur, nombre de pigeons, confiance IA, signalements, likes).

= Planification

Environ 24 périodes en classe et 50 périodes hors cours. Le planning commence en semaine 4. Les semaines 1 à 3 servent à former le groupe et choisir le sujet.

#table(
  columns: (auto, 1fr, auto),
  [Semaine], [Contenu], [Livrable / jalon],
  [S4], [repo, projet Flutter (MVVM, BLoC, Clean Architecture), projet Supabase, i18n (FR/EN). Personas et scénarios d'usage], [*Validation du cahier des charges*],
  [S5], [Wireframes des écrans clés, design system (palette, typographies, composants), maquettes haute fidélité du login, de la carte et du viseur], [],
  [S6], [Maquettes haute fidélité du détail, du Pigeondex et du profil. Authentification Supabase et navigation. Début du rapport (chapitre UX)], [Maquettes validées],
  [S7], [Carte, géolocalisation, épingles avec anneau de temps restant (données de test), d'après les maquettes], [],
  [S8], [Caméra avec viseur, publication d'une photo avec GPS et description, upload vers Supabase Storage], [],
  [S9], [Détail d'un post, likes, signalement, modération (masquage à 3 signalements)], [],
  [S10], [Points, expiration 24 h, Pigeondex, profil], [],
  [S11], [Erreurs et cas limites (permissions, réseau). Étude de faisabilité du modèle IA : modèle pré-entraîné, test de précision sur des photos de pigeons et d'autres oiseaux], [Version fonctionnelle complète (MVP)],
  [S12], [Tests utilisateurs (SUS), corrections UX. Si l'étude IA est concluante : intégration du modèle. Sinon : classements, niveaux, badges], [],
  [S13], [Nettoyage du code, tests, rapport (15 à 20 pages), manuel utilisateur, préparation de la démo], [*Rendu le lundi avant la dernière séance*],
  [S14], [Présentation finale avec démo], [*Présentation*],
)

Un planning « avant/après » sera tenu à jour pour l'annexe du rapport.

= Répartition des rôles

#table(
  columns: (auto, 1fr),
  [Membre], [Responsabilités principales],
  [Jérémy Prin], [Backend Supabase et authentification. Carte, géolocalisation et épingles. Détail d'un post, likes, signalement et modération. Maquettes du login, de la carte et du détail. Gestion des erreurs réseau et permissions],
  [Michael Strefeler], [Caméra, viseur, publication et upload. Points et expiration 24 h. Pigeondex et profil. Maquettes du viseur, du Pigeondex et du profil. Internationalisation (FR/EN). Étude de faisabilité du modèle IA],
  [Les deux], [Architecture initiale (MVVM, BLoC, Clean Architecture), personas, scénarios, design system, tests utilisateurs, rapport, manuel utilisateur, présentation],
)