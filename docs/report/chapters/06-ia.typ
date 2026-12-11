#import "../template.typ": fit-width
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= IA embarquée

== Objectif

L'IA compte les pigeons d'une photo avant sa publication, pour attribuer les points et écarter les photos sans pigeon. Elle tourne sur le téléphone : la photo ne quitte pas l'appareil pour être analysée, l'analyse fonctionne sans réseau et ne coûte rien côté serveur.

== Origine des modèles

Les modèles ne sont pas un travail de ce cours. Ils viennent de _piaf_, un projet du cours TSM_MachLeData (_Machine Learning and Data in Operation_) réalisé par Jérémy Prin, Justin Gachet, Ismail Mehmeti et Jean-Nicolas Thurre. Piaf entraîne les modèles en Python, en publie des versions et les sert par l'API `pigeon-api`. Nous l'avons intégré à Pigeon Finder avec l'accord de tout le groupe piaf.

// TODO : vérifier la liste des tâches de piaf ci-dessous avec le groupe.
Piaf a pris en charge la collecte et l'annotation des données, l'entraînement et l'évaluation des modèles, le script de référence, la publication des versions et l'API. Dans ce cours, nous avons réalisé l'exécution des modèles sur le téléphone, la réécriture du pipeline en Dart, le téléchargement et la vérification des versions, l'écran de résultat et l'envoi des retours des utilisateurs à piaf. L'application ne fait donc que l'inférence, et ce chapitre décrit cette intégration.

L'étude de faisabilité prévue en semaine 11 du cahier des charges a été réalisée dans le cadre de TSM_MachLeData : le choix des modèles, leur entraînement et la mesure de leur précision sur des photos de pigeons et d'autres oiseaux font partie de piaf.

== Pipeline en deux étapes

#figure(
  fit-width(diagram(
    spacing: (8mm, 8mm),
    node-shape: rect,
    node-stroke: 0.6pt,
    node-corner-radius: 3pt,
    node((0, 0), [Photo\ (EXIF)]),
    node((1, 0), [Letterbox\ 512 × 512]),
    node((2, 0), [*Détecteur*\ boîtes d'oiseaux], fill: rgb("#DDF1EC")),
    node((3, 0), [Recadrage\ carré +15 %]),
    node((4, 0), [*Classifieur*\ espèce], fill: rgb("#DDF1EC")),
    node((5, 0), [Résultat]),
    edge((0, 0), (1, 0), "-|>"),
    edge((1, 0), (2, 0), "-|>"),
    edge((2, 0), (3, 0), "-|>"),
    edge((3, 0), (4, 0), "-|>"),
    edge((4, 0), (5, 0), "-|>"),
  )),
  caption: [Pipeline de détection exécuté sur l'appareil],
)

Un seul classifieur, comme prévu dans le cahier des charges, aurait seulement dit s'il y a un pigeon. Or le jeu donne des points par pigeon. Le pipeline sépare donc deux tâches :

+ La photo est redressée selon son orientation, puis mise au format 512 × 512 avec des bandes grises.
+ Le *détecteur* trouve les oiseaux. Les boîtes trop peu sûres sont écartées, et celles qui se recouvrent sont fusionnées.
+ Chaque oiseau est recadré avec une marge, puis passé au *classifieur*, qui choisit entre pigeon biset, pigeon ramier, tourterelle turque et « autre ». Sous un seuil de confiance, il répond « autre ».

Les seuils, les tailles d'entrée et la normalisation ne sont pas écrits dans l'app : ils accompagnent chaque version des modèles, dans un manifeste.

== Fidélité à la référence

Un même modèle peut donner un autre résultat si l'image est préparée un peu différemment. Nous avons donc réécrit en Dart, étape par étape, le script de référence de piaf, jusqu'aux détails qui changent un pixel : la méthode de redimensionnement, l'arrondi, la couleur des bandes grises. Deux tests comparent les boîtes et les espèces trouvées par l'app à celles du script Python, l'un sur l'ordinateur, l'autre sur un vrai téléphone.

== Performance et distribution

L'analyse tourne dans un fil d'exécution séparé (un _isolate_), qui charge les deux modèles une fois. L'interface reste fluide pendant l'analyse. Le moteur essaie d'abord le GPU et repasse sur le CPU si le GPU ne peut pas exécuter un modèle.

// TODO : ajouter les temps d'inférence mesurés (le PostCubit les journalise).

Les modèles pèsent environ 12 Mo et ne sont pas dans Git. Une version est embarquée dans l'app comme solution de repli. Au démarrage, l'app demande la dernière version à `pigeon-api`, télécharge les fichiers et vérifie leur taille et leur empreinte SHA-256 avant de les utiliser. Un modèle amélioré peut ainsi être déployé sans publier une nouvelle version de l'app ; le manifeste indique la version minimale de l'app compatible.

== L'utilisateur dans la boucle

Sur l'écran de résultat, chaque oiseau détecté est encadré avec son espèce. L'utilisateur peut toucher un cadre pour indiquer que ce n'est pas un pigeon. Le nombre publié est le nombre d'oiseaux détectés moins ceux qu'il a retirés.

Ces corrections servent à améliorer le modèle. Chaque analyse envoie à `pigeon-api` un événement anonyme (temps d'inférence, version du modèle, résultat), et chaque publication envoie un retour par oiseau, accord ou « pas un pigeon ». Avec le consentement de l'utilisateur, la photo et son nombre de pigeons rejoignent aussi le jeu de données d'entraînement. Si la communauté masque ensuite la photo, l'exemple est réétiqueté « 0 pigeon ». Hors ligne, les événements attendent dans une file sur le téléphone, limitée à 2000 ; au-delà, les plus anciens sont abandonnés.
