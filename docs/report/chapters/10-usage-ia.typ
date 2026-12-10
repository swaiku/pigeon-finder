= Utilisation de l'IA générative

Ce chapitre décrit comment nous avons utilisé des outils d'IA générative pendant le projet. Il ne concerne pas les modèles de vision embarqués dans l'application (chapitre 6), mais les assistants qui nous ont aidés à concevoir, coder et rédiger.

== Outils utilisés

// TODO : lister les outils réellement utilisés par chacun (assistant de code, chat, génération d'images…), avec la version si possible.

#table(
  columns: (auto, auto, 1fr),
  [Outil], [Utilisé par], [Usage],
  [Claude Code (Anthropic)], [Michael Strefeler], [_TODO_],
  [Claude Code (Anthropic)], [Jérémy Prin], [_TODO_],
)

== Usages par phase

// TODO : pour chaque phase, dire si l'IA a été utilisée, pour quoi, et ce qui a été écrit sans elle.

#table(
  columns: (auto, 1fr),
  [Phase], [Usage de l'IA],
  [Idée et cahier des charges], [_TODO_],
  [Maquettes et design system], [_TODO_],
  [Code Flutter], [_TODO_],
  [Schéma et règles Supabase], [_TODO_],
  [Intégration des modèles de vision], [_TODO_],
  [Tests], [_TODO_],
  [Rapport], [Premier jet généré par Claude Code, puis relu, corrigé et complété par nous.],
)

== Contrôle et responsabilité

// TODO : décrire comment le contenu produit par l'IA a été vérifié.
// Pistes : relecture de chaque PR par l'autre membre, CI (analyse statique et tests),
// vérification des faits du rapport dans le code, réécriture des passages inexacts.

Nous restons responsables de tout le contenu du projet. Aucune proposition de l'IA n'a été intégrée sans être relue, comprise et testée par l'un de nous.

// TODO : vérifier que la phrase ci-dessus est vraie, ou la nuancer.

== Données partagées avec les outils

// TODO : préciser ce qui a été envoyé aux outils (code source, schéma de la base)
// et ce qui ne l'a jamais été (clés Supabase, données d'utilisateurs, photos).

== Retour d'expérience

// TODO : ce qui a bien marché, ce qui a moins bien marché (erreurs de l'IA, temps de vérification), ce que nous referions autrement.
