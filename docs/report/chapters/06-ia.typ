#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

= IA embarquée

== Objectif

L'IA doit compter les pigeons d'une photo avant sa publication, pour attribuer les points et limiter les photos sans pigeon. Elle tourne *sur le téléphone* : la photo n'a pas besoin de quitter l'appareil pour être analysée, l'analyse fonctionne sans réseau et ne coûte rien côté serveur.

== Origine des modèles

Les modèles ne sont pas un travail de ce cours. Ils viennent de _piaf_, un projet réalisé dans le cours TSM_MachLeData (_Machine Learning and Data in Operation_) par Jérémy Prin, Justin Gachet, Ismail Mehmeti et Jean-Nicolas Thurre. Piaf entraîne les modèles en Python, publie des versions et les sert par l'API `pigeon-api`. Nous l'avons intégré à Pigeon Finder avec l'accord de tout le groupe piaf.

// TODO : vérifier la liste des tâches de piaf ci-dessous avec le groupe.
La séparation du travail est la suivante :
- *piaf (TSM_MachLeData) :* collecte et annotation des données, entraînement et évaluation des modèles, script de référence, publication des versions et API ;
- *Pigeon Finder (ce cours) :* exécution des modèles sur le téléphone, réimplémentation du pipeline en Dart, téléchargement et vérification des versions, interface de résultat, envoi des retours des utilisateurs à piaf.

L'application ne fait donc que l'inférence ; ce chapitre décrit cette intégration.

== Pipeline en deux étapes

#figure(
  diagram(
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
  ),
  caption: [Pipeline de détection exécuté sur l'appareil],
)

+ La photo est décodée et redressée selon son orientation EXIF.
+ Le *détecteur* (`detector.tflite`) trouve les oiseaux. L'image est mise au format 512 × 512 avec des bandes grises (_letterbox_). Les boîtes sous un score de 0,5 sont écartées, et les boîtes qui se recouvrent sont fusionnées (NMS, IoU 0,7).
+ Chaque oiseau est recadré en carré avec une marge de 15 %, puis passé au *classifieur* (`classifier.tflite`), qui choisit entre pigeon biset, pigeon ramier, tourterelle turque et « autre ».
+ Si la probabilité la plus haute est sous le seuil d'abstention (0,548), le classifieur répond « autre » plutôt que de deviner.

Les seuils, les tailles d'entrée et la normalisation ne sont pas codés dans l'app : ils viennent du manifeste de la version (`manifest.json`), avec les modèles.

== Parité avec la référence Python

Un même modèle peut donner des résultats différents si le prétraitement diffère d'un pixel. Le pipeline (`lib/features/detection/data/pipeline/pigeon_pipeline.dart`) réimplémente donc pas à pas le script de référence de piaf, en Dart pur : le redimensionnement bilinéaire d'OpenCV avec ses coefficients sur 11 bits, l'arrondi « au pair » de Python, le gris 114 du letterbox d'Ultralytics.

Deux tests le vérifient :
- `test/features/detection/parity_test.dart` exécute les modèles sur l'ordinateur et compare les boîtes et les espèces à celles du script Python ;
- `integration_test/detection_parity_test.dart` fait la même chose sur un vrai téléphone, avec le GPU.

== Performance

L'inférence tourne dans un *isolate* dédié, qui charge les deux modèles une fois et traite tout le pipeline : l'interface ne bloque pas pendant l'analyse. LiteRT essaie d'abord le GPU et repasse sur le CPU si le GPU ne peut pas compiler un modèle.

// TODO : ajouter les temps d'inférence mesurés (le PostCubit les journalise).

== Distribution des modèles

Les modèles (environ 12 Mo) ne sont pas dans Git. Une version est embarquée dans l'app comme solution de repli. Au démarrage, l'app demande la dernière version à l'API `pigeon-api` (`GET /models/latest`), télécharge les fichiers et vérifie la taille et l'empreinte SHA-256 de chacun avant de l'utiliser (`release_store.dart`). Un nouveau modèle peut ainsi être déployé sans publier une nouvelle version de l'app ; le manifeste indique la version minimale de l'app compatible.

== L'utilisateur dans la boucle

Sur l'écran de résultat, chaque oiseau détecté est encadré avec son espèce. L'utilisateur peut taper un cadre pour indiquer « ce n'est pas un pigeon ». Le nombre publié est le nombre d'oiseaux détectés moins ceux qu'il a retirés.

Ces corrections servent à améliorer le modèle :
- chaque analyse envoie un événement de télémétrie anonyme (temps d'inférence, version du modèle, résultat) ;
- chaque publication envoie un retour par oiseau : accord, ou « pas un pigeon » ;
- avec le consentement de l'utilisateur, la photo et son nombre de pigeons rejoignent le jeu de données d'entraînement (`training_samples`). Si la photo est ensuite masquée par la communauté, l'exemple est réétiqueté « 0 pigeon ».

Les événements attendent dans une file sur le téléphone tant qu'il est hors ligne (2000 au maximum, les plus anciens sont abandonnés).
