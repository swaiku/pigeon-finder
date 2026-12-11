= Erreurs et internationalisation

== Gestion des erreurs

Le cahier des charges demandait un message clair pour chaque erreur prévisible. Nous avons choisi de traduire les erreurs en types du domaine dès la couche données : une exception de Supabase, du GPS ou du moteur d'inférence ne remonte jamais telle quelle jusqu'à l'écran.

#table(
  columns: (auto, 1fr),
  [Type d'erreur], [Cas],
  [Réseau], [Pas de connexion ou délai dépassé],
  [Authentification], [Code invalide, pseudo déjà pris],
  [Limite atteinte], [Trop de publications ou de codes demandés, avec le délai avant de réessayer],
  [Permission, position], [Permission caméra ou GPS refusée, GPS indisponible],
  [Photo trop lourde], [Photo au-dessus de la limite de 5 Mo],
  [Modèle], [Modèles impossibles à charger ou à exécuter],
  [Serveur], [Toute autre erreur du serveur],
)

Le ViewModel transforme chaque erreur en un état de l'écran, et la vue choisit le message traduit, par exemple :

- « Accès à la position refusé : on en a besoin pour placer ta photo sur la carte. »
- « Tu as beaucoup publié cette dernière heure. Réessaie plus tard. »
- « La photo est trop lourde (5 Mo max). »

Les écrans de liste (carte, Pigeondex, classement, profil) partagent les mêmes composants d'état vide et d'erreur, avec un bouton pour réessayer. La limite de publications et la taille maximale des photos sont des règles du backend, mais l'utilisateur les voit comme des messages du jeu.

== Hors ligne

La consultation demande le réseau. Sans connexion, l'app affiche une erreur et propose de réessayer. L'analyse par l'IA fonctionne hors ligne, et les retours envoyés au modèle attendent dans une file locale. La file d'attente des publications, prévue en option dans le cahier des charges, n'a pas été réalisée.

// TODO : confirmer que la file d'attente des publications hors ligne est bien listée comme non réalisée.

== Internationalisation

L'application est traduite en français et en anglais avec le mécanisme standard de Flutter : les textes sont dans un fichier par langue, et le code qui y accède est généré. Aucun texte n'est écrit en dur dans les écrans, et la langue suit celle du téléphone. Nous avons choisi le tutoiement et un ton familier, qui conviennent au public visé et au côté ludique du jeu.
