= Erreurs et internationalisation

== Gestion des erreurs

Les erreurs sont traduites en types du domaine dès la couche données (`lib/core/error/failures.dart`). Une exception de Supabase, de `geolocator` ou de LiteRT ne remonte jamais telle quelle jusqu'à la vue.

#table(
  columns: (auto, 1fr),
  [Failure], [Cas],
  [`NetworkFailure`], [Pas de connexion ou délai dépassé],
  [`AuthFailure`, `UsernameTakenFailure`], [Code OTP invalide, pseudo déjà pris],
  [`RateLimitFailure`], [Trop de publications ou de codes demandés, avec le délai avant de réessayer],
  [`PermissionFailure`, `LocationFailure`], [Permission caméra ou GPS refusée, GPS indisponible],
  [`PhotoTooLargeFailure`], [Photo au-dessus de la limite de 5 Mo du Storage],
  [`ModelFailure`], [Modèles impossibles à charger ou à exécuter],
  [`ServerFailure`], [Toute autre erreur du serveur],
)

Le ViewModel transforme chaque `Failure` en une valeur d'état (par exemple `PostError.rateLimited`), et la vue choisit le message traduit. Exemples :

- « Accès à la position refusé : on en a besoin pour placer ta photo sur la carte. »
- « Tu as beaucoup publié cette dernière heure. Réessaie plus tard. »
- « La photo est trop lourde (5 Mo max). »

Les écrans de liste (carte, Pigeondex, classement, profil) utilisent les composants partagés `PfErrorState` et `PfEmptyState`, avec un bouton pour réessayer.

Le rate limit côté serveur et la limite de taille sont ainsi des règles du backend, mais l'utilisateur les voit comme des messages clairs, pas comme des échecs techniques.

== Hors ligne

La consultation demande le réseau ; sans connexion, l'app affiche une erreur et propose de réessayer. L'analyse IA, elle, fonctionne hors ligne, et les événements de télémétrie attendent dans une file locale.

// TODO : décider si la file d'attente des publications hors ligne (prévue en option dans le cahier) est mentionnée comme non réalisée dans le bilan.

== Internationalisation

L'application est traduite en français et en anglais avec le mécanisme standard de Flutter (`flutter_localizations`, `intl`). Les textes sont dans `lib/l10n/app_fr.arb` et `app_en.arb`, et les classes Dart sont générées (`l10n.yaml`). Aucun texte n'est codé en dur dans les widgets. La langue suit celle du téléphone.

Le ton est volontairement familier (tutoiement) pour coller au public cible et au côté ludique.
