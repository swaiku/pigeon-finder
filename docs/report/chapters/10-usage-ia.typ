= Utilisation de l'IA générative

Ce chapitre décrit comment nous avons utilisé des assistants d'IA générative pour concevoir, coder et rédiger. Les modèles de vision de l'application sont décrits au chapitre 6.

== Outils utilisés

#table(
  columns: (auto, auto, 1fr),
  [Outil], [Utilisé par], [Usage],
  [Claude Code (Anthropic)], [Jérémy Prin], [Assistant de code dans le terminal, utilisé sur tout le projet : code Flutter, migrations Supabase, tests, CI et rapport. Il travaille directement dans le dépôt, à partir d'instructions écrites par l'utilisateur.],
  [Claude Code (Anthropic)], [Michael Strefeler], [Utilisé pour la mise en place de Supabase (migrations, RLS, Edge Functions), les fonctionnalités Flutter (caméra et publication, Pigeondex, page de profil), leurs tests, et le rapport.],
)

== Usages par phase

Le tableau décrit l'usage de Jérémy Prin.

#table(
  columns: (auto, 1fr),
  [Phase], [Usage de l'IA],
  [Idée et cahier des charges], [L'idée du jeu, les règles et le périmètre sont les nôtres. L'IA a servi à reformuler le cahier des charges et à vérifier qu'il couvrait les exigences du cours.],
  [Maquettes et design system], [Les maquettes ont été dessinées dans Penpot. L'IA a aidé à traduire les valeurs du design system (couleurs, typographies, espacements) en thème Flutter et à créer les composants `Pf` à partir des maquettes.],
  [Code Flutter], [Écriture des fonctionnalités par petites étapes : nous fixions l'architecture (MVVM, couches, Cubit ou Bloc) et le comportement attendu, l'IA proposait le code, puis nous le relisions et le corrigions avant de l'ouvrir en pull request.],
  [Schéma et règles Supabase], [Rédaction des migrations SQL, des politiques RLS et des Edge Functions. L'IA a aussi servi à relire le schéma pour chercher des failles, par exemple la position d'un joueur qu'on aurait pu retrouver par le classement.],
  [Intégration des modèles de vision], [Réécriture en Dart du pipeline de piaf. Les écarts avec le script Python ont été repérés par les tests de comparaison, pas par l'IA.],
  [Tests], [Écriture des tests des ViewModels, des données et du pipeline, à partir des cas que nous voulions couvrir.],
  [Rapport], [Premier jet généré à partir du code et du cahier des charges, schémas compris, puis relu, corrigé et complété par nous. L'IA a aussi exporté les maquettes depuis Penpot.],
)

== Contrôle et responsabilité

Rien de ce que l'IA a produit n'est entré dans le projet sans contrôle. Nous avons appliqué quatre garde-fous :

- *Relecture humaine.* Toute modification passe par une pull request relue par l'autre membre, que le code vienne de l'IA ou non.
- *Contrôles automatiques.* La CI refuse un code mal formaté, un avertissement de l'analyse statique ou un test qui échoue. Les hooks font les mêmes vérifications avant chaque push.
- *Tests de comportement.* Les tests vérifient ce que fait le code, et les tests de comparaison avec le script Python vérifient le pipeline de vision.
- *Vérification du rapport.* Les faits du rapport (valeurs, règles, versions) ont été vérifiés dans le code et l'historique Git, et les passages inexacts ont été réécrits.

Nous restons responsables de tout le contenu du projet. Chaque proposition de l'IA a été relue, comprise et testée par l'un de nous avant d'être intégrée.

== Données partagées avec les outils

L'assistant a eu accès au code source, au schéma de la base et à l'historique Git. Les clés Supabase et de `pigeon-api` sont dans un fichier local ignoré par Git et dans les secrets GitHub, et n'ont jamais été transmises à l'outil. Aucune donnée d'utilisateur ni aucune photo publiée ne lui a été envoyée. Les fichiers de configuration des assistants sont exclus du dépôt.

== Retour d'expérience

L'IA a fait gagner du temps sur le code répétitif : couches de données, états des ViewModels, tests, migrations. Elle a été moins fiable sur les détails qu'elle ne pouvait pas vérifier seule, comme le prétraitement exact des images ou les droits des rôles Supabase. Une erreur de droits du rôle de service n'a ainsi été trouvée qu'en testant la suppression de compte. Le temps gagné à l'écriture a donc été en partie dépensé en relecture et en tests, et c'est ce contrôle qui a rendu l'outil utile.

// TODO : ajouter le retour de Michael.
