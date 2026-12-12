#import "../template.typ": fit-width
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "../template.typ": coul

#let screen(path, label) = figure(
  image(path, width: 100%, height: 7.6cm, fit: "contain"),
  caption: label,
  supplement: none,
  numbering: none,
  gap: 4pt,
)

= Conception de l'interface

== Démarche

// TODO : ajouter les retours obtenus lors de la validation des maquettes.
Nous n'avons pas fait de wireframes. Le design system et les scénarios d'usage étaient assez précis pour dessiner directement les écrans en haute fidélité dans Penpot (#link("penpot.app")), un écran par étape de scénario, en commençant par le parcours le plus fréquent : carte, caméra, vérification, publication. Les éléments répétés (bouton principal, champ de saisie, case du code, barre d'onglets) sont devenus des composants Penpot dès les premières maquettes. Ces mêmes composants ont ensuite été recréés un à un dans Flutter, ce qui a rendu le passage de la maquette au code assez direct.

Les maquettes ont aussi servi à trancher des questions de jeu avant d'écrire du code : que voit l'utilisateur quand l'IA refuse sa photo, comment montrer le temps restant d'une photo sans ajouter de texte, que montrer quand le joueur est loin dans le classement.

== Design system

Toutes les valeurs visuelles sont définies une seule fois dans le thème de l'application, et aucun écran ne fixe lui-même une couleur ou un espacement.

- *Couleurs.* La palette reprend la ville et le pigeon : un bleu nuit #coul("#1F3A5F") pour le texte et les fonds sombres, un rouge #coul("#EE3350") pour les épingles et l'action principale, un vert irisé #coul("#2E9C8F") qui rappelle les reflets du cou, un jaune grain #coul("#F6B93B"), et des fonds crème proches du pavé. Chaque couleur d'état (succès, danger, avertissement) a un fond et une couleur de texte.
- *Typographie.* Fredoka, arrondie, pour les titres ; Nunito pour le texte courant ; JetBrains Mono pour les chiffres.
- *Espacements et formes.* Une échelle nommée de 2 à 32 px, des tailles fixes pour les icônes et les avatars, des rayons d'arrondi communs, et des durées d'animation partagées.

Les composants réutilisables portent le préfixe `Pf` (Pigeon Finder) : boutons, champs texte, champ du code, cartes, puces, contrôle segmenté, barre de progression, bouton like, ligne de classement, avatar, photo, états vides et d'erreur. Un écran est surtout un assemblage de ces composants, ce qui garde l'application cohérente et rend un futur mode sombre peu coûteux.

== Navigation

#figure(
  fit-width(diagram(
    spacing: (10mm, 8mm),
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 0), [Bienvenue]),
    node((1, 0), [E-mail]),
    node((2, 0), [Code]),
    node((3, 0), [Pseudo]),
    node((4, 0), [Localisation]),
    edge((0, 0), (1, 0), "-|>"),
    edge((1, 0), (2, 0), "-|>"),
    edge((2, 0), (3, 0), "-|>"),
    edge((3, 0), (4, 0), "-|>"),
    node(enclose: ((0, 0), (4, 0)), [], stroke: (dash: "dashed"), inset: 6pt, name: <onb>),
    node((0.5, 1.4), [*Carte*], fill: rgb("#FDE3E7"), name: <map>),
    node((1.5, 1.4), [Pigeondex], fill: rgb("#FDE3E7")),
    node((2.5, 1.4), [Classement], fill: rgb("#FDE3E7")),
    node((3.5, 1.4), [Profil], fill: rgb("#FDE3E7")),
    node(enclose: ((0.5, 1.4), (3.5, 1.4)), [], stroke: 0.6pt, inset: 6pt, name: <shell>),
    node((0.5, 2.6), [Détail\ (feuille modale)], name: <detail>),
    node((2, 2.6), [Caméra\ (plein écran)], fill: rgb("#DDF1EC"), name: <cam>),
    node((3.5, 2.6), [Vérification\ et publication], fill: rgb("#DDF1EC"), name: <verif>),
    edge((4, 0), (3.5, 1.4), "-|>", bend: 20deg),
    edge(<map>, <detail>, "-|>"),
    edge((2, 1.75), <cam>, "-|>", [bouton central], label-side: left),
    edge(<cam>, <verif>, "-|>"),
  )),
  caption: [Parcours d'onboarding, onglets de la barre de navigation et écrans hors onglets],
)

L'application a deux zones. L'onboarding enchaîne cinq écrans courts, un par information demandée. Une fois connecté, l'utilisateur arrive dans une coquille qui garde une barre de navigation à quatre onglets : Carte, Pigeondex, Classement, Profil. Le bouton rouge au centre de la barre ouvre la caméra en plein écran, sans barre, pour laisser tout l'écran au viseur. Le détail d'une photo s'ouvre en feuille modale par-dessus la carte, pour que l'utilisateur garde sa position quand il la referme.

Une seule règle de redirection protège l'application. Sans session, l'utilisateur revient à l'écran de bienvenue. S'il est connecté mais n'a pas encore de pseudo, par exemple parce qu'il a fermé l'app pendant l'onboarding, il revient à l'écran du pseudo.

== Maquettes

#figure(
  grid(
    columns: 4,
    gutter: 8pt,
    screen("../assets/maquettes/bienvenue.png", [Bienvenue]),
    screen("../assets/maquettes/code.png", [Code par e-mail]),
    screen("../assets/maquettes/carte.png", [Carte]),
    screen("../assets/maquettes/fiche.png", [Détail d'une photo]),
  ),
  caption: [Maquettes Penpot : onboarding, carte et détail],
)

L'onboarding n'a pas de mot de passe : un code à 6 chiffres envoyé par e-mail suffit, ce qui supprime un écran et un oubli possible. Sur la carte, chaque épingle montre la photo en vignette, le nombre de pigeons et un anneau rouge qui se vide au fil des 24 h. Le temps restant se lit ainsi sans texte. Le détail reprend la photo, l'auteur, le lieu, l'heure et deux actions : roucouler (liker) et signaler.

#figure(
  grid(
    columns: 4,
    gutter: 8pt,
    screen("../assets/maquettes/camera.png", [Caméra]),
    screen("../assets/maquettes/verif-especes.png", [Vérification]),
    screen("../assets/maquettes/verif-refus.png", [Refus]),
    screen("../assets/maquettes/pigeondex.png", [Pigeondex]),
  ),
  caption: [Maquettes Penpot : publication et Pigeondex],
)

Le viseur rappelle la règle (« plus il y a de pigeons, plus tu gagnes de points »). Après la prise, l'écran de vérification encadre chaque oiseau détecté avec son espèce et sa confiance, et un oiseau incertain apparaît en jaune. Si aucun pigeon n'est trouvé, l'écran de refus nomme l'espèce reconnue, sur un ton léger. Le Pigeondex range les photos par mois et marque celles qui sont encore sur la carte.

#figure(
  grid(
    columns: 4,
    gutter: 8pt,
    screen("../assets/maquettes/classement.png", [Classement]),
    screen("../assets/maquettes/profil.png", [Profil]),
  ),
  caption: [Maquettes Penpot : classement et profil],
)

Le classement place les trois premiers sur un podium et garde la ligne du joueur toujours visible en bas, avec l'écart qui le sépare du joueur juste devant. Un joueur loin du podium a ainsi toujours un objectif proche. Le profil réunit le niveau, la progression vers le suivant, les statistiques, la photo encore visible sur la carte et les badges, ceux qui restent à gagner étant en pointillés.

// TODO capture : ajouter quelques captures de l'application réelle pour comparer avec les maquettes.

L'application finale suit ces maquettes, avec deux écarts décidés pendant le développement. Le bouton « Contester l'IA » de l'écran de refus a été remplacé par la correction inverse : l'utilisateur retire les oiseaux qui ne sont pas des pigeons (chapitre 6). Les onglets « Quartier, Paris, Monde » du classement sont devenus « 2 km, 20 km, pays, monde », pour une raison de confidentialité expliquée au chapitre 5.

== Gamification

Le jeu utilise deux mesures. Les *points* comptent les pigeons trouvés et servent au classement. L'*XP* mesure l'engagement et sert aux niveaux.

- Points : 10 par pigeon publié et 1 par like reçu. Ils sont retirés si la photo est masquée.
- XP : 20 par photo, 10 par jour actif, 2 par like donné. Il y a dix niveaux, de _Fledgling_ (0 XP) à _Rooftop King_ (3000 XP).
- Badges : 10 photos publiées, 25 likes donnés, 25 likes reçus, une photo avec 10 pigeons, une photo prise avant 7 h.

Nous avons séparé les deux mesures pour récompenser un joueur régulier même s'il est loin dans le classement. Les likes donnés rapportent de l'XP mais pas de points, ce qui encourage à explorer la carte sans permettre de gonfler son score.
