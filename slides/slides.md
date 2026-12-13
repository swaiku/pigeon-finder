---
theme: default
title: Pigeon Finder
info: Présentation finale · AdMoApp · MSE 26-27
author: Jérémy Prin, Michael Strefeler
colorSchema: light
fonts:
  provider: none
transition: slide-left
layout: center
class: text-center
exportFilename: pigeon-finder
---

<img src="/icon.png" class="w-32 h-32 mx-auto rounded-7 phone" style="border-width:0" />

<div class="kicker mt-6">AdMoApp · 26-27</div>

<h1 style="font-size:3.4rem;margin:.2rem 0 .6rem">Pigeon Finder</h1>

<p class="muted" style="font-size:1.15rem">Le réseau social des pigeons de la ville</p>

<p class="mt-8">Jérémy Prin · Michael Strefeler</p>

<!--
[0:15] Bonjour, on vous présente Pigeon Finder, notre projet pour AdMoApp.
-->

---

<div class="kicker">01 · Contexte</div>

# Une activité banale, rendue ludique

<div class="grid grid-cols-[1.25fr_1fr] gap-8 mt-2">
<div>

On croise des pigeons tous les jours en ville. **Pigeon Finder** en fait un jeu :

- on **photographie** les pigeons qu'on croise ;
- la photo est publiée sur une **carte partagée** pendant 24 h ;
- une **IA sur le téléphone** compte les pigeons, chaque pigeon rapporte des **points** ;
- la photo rejoint ensuite le **Pigeondex**, la galerie du joueur.

<p class="muted mt-4"><b>Public :</b> étudiants et jeunes adultes en ville, joueurs occasionnels.</p>

</div>
<div class="flex flex-col gap-3">
  <div class="card tint-danger"><h3>⚡ Rapide</h3><p>Publier en quelques secondes : ouvrir l'app, viser, valider.</p></div>
  <div class="card tint-success"><h3>🛡️ Fiable</h3><p>Deux filtres : l'IA avant la publication, les signalements après.</p></div>
  <div class="card tint-warning"><h3>🏆 Ludique</h3><p>Points, niveaux, badges et classements autour de soi.</p></div>
</div>
</div>

<!--
[0:45] Le constat : les pigeons sont partout, personne ne les regarde. L'idée : un réseau social autour d'eux.
Trois objectifs du cahier des charges : rapide, fiable, ludique. Public : étudiants et jeunes adultes en ville.
-->

---

<div class="kicker">01 · Contexte</div>

# Principe du jeu

<div class="grid grid-cols-3 gap-4 mt-2">
  <div class="card">
    <div class="big">1</div>
    <h3 class="mt-2">Photographier</h3>
    <p>Chaque pigeon dans le cadre rapporte <b class="mono">10 pts</b>, chaque like reçu <b class="mono">1 pt</b>.</p>
  </div>
  <div class="card">
    <div class="big">24 h</div>
    <h3 class="mt-2">Sur la carte</h3>
    <p>Un anneau rouge autour de l'épingle se vide avec le temps. Ensuite, la photo reste dans le Pigeondex.</p>
  </div>
  <div class="card">
    <div class="big">3</div>
    <h3 class="mt-2">Signalements</h3>
    <p>Si une photo sans pigeon passe l'IA, 3 joueurs différents suffisent à la masquer et à retirer ses points.</p>
  </div>
</div>

<h3 class="mt-6">Contexte et capteurs</h3>

<div class="grid grid-cols-4 gap-3 mt-1">
  <div class="card"><p><b>📷 Caméra</b><br>photo et analyse par l'IA</p></div>
  <div class="card"><p><b>📍 GPS</b><br>position, carte centrée, ville et pays</p></div>
  <div class="card"><p><b>🕒 Heure</b><br>expiration à 24 h, badge « lève-tôt »</p></div>
  <div class="card"><p><b>📶 Réseau</b><br>erreurs claires, retours IA en file hors ligne</p></div>
</div>

<!--
[0:45] Trois règles simples. Le cours demandait d'être context-aware et d'utiliser un capteur :
on utilise la caméra, le GPS, l'heure et l'état du réseau.
-->

---

<div class="kicker">02 · Conception</div>

# Design system et maquettes

<div class="grid grid-cols-[1fr_2.1fr] gap-8 mt-1">
<div>

<h3>Couleurs : la ville et le pigeon</h3>
<div class="flex gap-2 flex-wrap mt-2 mb-4">
  <div class="w-10 h-10 rounded-full" style="background:var(--night)" title="night"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--pin)" title="pin"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--iridescent)" title="iridescent"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--grain)" title="grain"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--river)" title="river"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--park)" title="park"></div>
  <div class="w-10 h-10 rounded-full" style="background:var(--pavement);border:1.5px solid var(--trait)" title="pavement"></div>
</div>

<h3>Typographies</h3>
<p style="font-family:Fredoka;font-weight:700;font-size:1.3rem;margin:.2rem 0">Fredoka · titres</p>
<p style="margin:0">Nunito · texte courant</p>
<p class="mono" style="margin:0 0 1rem">JetBrains Mono · 1 240 pts</p>

<p class="muted" style="font-size:.82rem">Maquettes haute fidélité dans <b>Penpot</b>, puis composants <code>Pf*</code> recréés un à un dans Flutter.</p>

</div>
<div class="grid grid-cols-4 gap-3 items-start">
  <img src="/maquettes/carte.png" class="phone" />
  <img src="/maquettes/camera.png" class="phone" />
  <img src="/maquettes/verif-especes.png" class="phone" />
  <img src="/maquettes/profil.png" class="phone" />
</div>
</div>

<!--
[0:45] Pas de wireframes : on est partis du design system pour dessiner directement en haute fidélité dans Penpot.
La palette vient de l'icône : bleu nuit, rouge épingle, vert irisé du cou du pigeon, jaune grain.
Chaque élément répété est devenu un composant Pf dans Flutter, l'app suit donc les maquettes.
-->

---

<div class="kicker">03 · Architecture</div>

# Architecture et technologies

<div class="grid grid-cols-[1fr_auto_1.5fr_auto_1.5fr] items-center gap-x-3 gap-y-4 mt-1">
  <div class="box dashed"><b>Capteurs</b><code>camera</code>, <code>geolocator</code></div>
  <div class="arrow">→</div>
  <div class="box tint-danger" style="border-width:2.5px"><b>App Flutter</b>Android · iOS<br><code>flutter_bloc</code> · <code>go_router</code> · <code>get_it</code><br><code>flutter_map</code> + OpenStreetMap</div>
  <div class="arrow">⇄<br>comptes, posts,<br>photos</div>
  <div class="box tint-warning"><b>Supabase</b>Auth (code par e-mail)<br>PostgreSQL + PostGIS<br>Storage · Edge Functions</div>
  <div></div><div></div>
  <div class="box tint-success"><b>2 modèles LiteRT</b>TensorFlow Lite, sur l'appareil</div>
  <div class="arrow">⇄<br>modèles, retours</div>
  <div class="box tint-slate"><b>pigeon-api</b> (projet piaf)<br>versions des modèles, télémétrie</div>
</div>

<div class="grid grid-cols-[1.5fr_1fr] gap-6 mt-6">
<div class="card">
  <h3>Client : MVVM + Clean Architecture, par fonctionnalité</h3>
  <div class="flex items-center gap-2 mt-2">
    <div class="box tint-danger flex-1"><b>Présentation</b>pages, Cubit / Bloc</div>
    <div class="arrow">→</div>
    <div class="box tint-success flex-1" style="border-width:2.5px"><b>Domaine</b>entités, contrats<br>Dart pur</div>
    <div class="arrow">←</div>
    <div class="box tint-warning flex-1"><b>Données</b>Supabase, GPS,<br>LiteRT, API</div>
  </div>
</div>
<div class="card">
  <h3>Cubit partout, Bloc pour la carte</h3>
  <p>La carte doit contrôler le rythme de ses événements : déplacement, GPS, rafraîchissement des posts.</p>
  <p class="muted mt-2" style="font-size:.75rem">Aussi : Penpot, i18n FR/EN, GitHub Actions.</p>
</div>
</div>

<!--
[1:15] Trois parties. L'app Flutter porte l'interface, les capteurs et l'inférence. Supabase porte tout ce qui est partagé entre joueurs.
pigeon-api, du projet piaf d'un autre cours, fournit les modèles et reçoit les retours.
Règle : ce qui doit être juste pour tous est sur le serveur, ce qui doit être rapide est sur le téléphone.
Côté client : trois couches par fonctionnalité, les dépendances pointent vers le domaine. On peut changer Supabase ou le modèle
sans toucher aux écrans, et tester un ViewModel sans réseau. Pas de mot de passe : un code par e-mail suffit.
-->

---

<div class="kicker">03 · Backend</div>

# Les règles du jeu vivent sur le serveur

<p class="muted" style="margin-top:-.6rem">Le client n'est pas digne de confiance : une app modifiée pourrait s'attribuer des points.</p>

<div class="grid grid-cols-3 gap-4 mt-6">
  <div class="card"><h3>🧮 Score</h3><p>Un <b>trigger</b> calcule les points à l'insertion (10 / pigeon) et refuse un 21<sup>e</sup> post dans l'heure.</p></div>
  <div class="card"><h3>🚩 Modération</h3><p>Un seul like ou signalement par joueur. Au 3<sup>e</sup> signalement, un trigger masque le post et retire ses points.</p></div>
  <div class="card"><h3>⏳ Expiration</h3><p>Pas de tâche planifiée : chaque lecture (<b>RLS</b>, Storage, requêtes) filtre les posts de plus de 24 h.</p></div>
</div>

<h3 class="mt-8">Une publication, étape par étape</h3>

<div class="flex items-center gap-2 mt-2">
  <div class="box tint-danger flex-1"><b>1. Upload</b>photo dans <code>photos</code></div><div class="arrow">→</div>
  <div class="box tint-danger flex-1"><b>2. Insertion</b>dans <code>posts</code></div><div class="arrow">→</div>
  <div class="box tint-warning flex-1"><b>3. Trigger</b>auteur, date, points, limite</div><div class="arrow">→</div>
  <div class="box tint-warning flex-1"><b>4. RLS</b>post et photo au nom du joueur</div><div class="arrow">→</div>
  <div class="box tint-success flex-1"><b>5. Carte</b>rechargée</div>
</div>

<!--
[0:45] Tout ce qui touche au score, à la modération et à la visibilité est dans PostgreSQL : triggers, fonctions et politiques RLS.
Le schéma est versionné en migrations SQL.
Si on a le temps : le classement (2 km, 20 km, pays, monde) est centré sur le dernier post du joueur, jamais sur une position envoyée
par le client, sinon on pourrait retrouver où un autre joueur a publié. Deux Edge Functions : suppression du compte et copie des photos d'entraînement.
-->

---

<div class="kicker">03 · IA embarquée</div>

# Compter les pigeons sur le téléphone

<div class="flex items-center gap-2 mt-2">
  <div class="box">Photo<br><span class="muted">EXIF</span></div><div class="arrow">→</div>
  <div class="box">Letterbox<br><span class="mono">512×512</span></div><div class="arrow">→</div>
  <div class="box tint-success"><b>Détecteur</b>boîtes d'oiseaux</div><div class="arrow">→</div>
  <div class="box">Recadrage<br><span class="mono">+15 %</span></div><div class="arrow">→</div>
  <div class="box tint-success"><b>Classifieur</b>biset, ramier,<br>tourterelle, autre</div><div class="arrow">→</div>
  <div class="box tint-danger"><b>N pigeons</b></div>
</div>

<div class="grid grid-cols-[1.6fr_1fr] gap-6 mt-6">
<div class="flex flex-col gap-3">
  <div class="card"><h3>Fidèle à la référence</h3><p>Pipeline réécrit en Dart depuis le script Python de piaf, testé contre lui sur PC et sur téléphone.</p></div>
  <div class="card"><h3>Humain dans la boucle</h3><p>Le joueur retire d'une touche un oiseau qui n'est pas un pigeon. Ses corrections reviennent à piaf.</p></div>
</div>
<div class="flex justify-center">
  <img src="/maquettes/verif-especes.png" class="phone" style="height:16rem" />
</div>
</div>

<!--
[0:45] Les modèles viennent de piaf, un projet de MachLeData. Notre travail ici : l'exécution sur le téléphone.
Deux étapes plutôt qu'un classifieur : on veut compter les pigeons, pas seulement dire s'il y en a.
Le point délicat a été la fidélité : un pixel de différence dans la préparation change le résultat.
Si on a le temps : inférence dans un isolate, modèles mis à jour depuis pigeon-api sans nouvelle version de l'app.
-->

---

<div class="kicker">04 · Tests</div>

# Tests et qualité

<div class="grid grid-cols-[1fr_1.5fr] gap-8 mt-1">
<div class="flex flex-col gap-3">
  <div class="card tint-danger"><div class="big">111</div><p class="mt-1">tests automatisés Flutter, avec de faux repositories écrits à la main</p></div>
  <div class="card tint-success"><div class="big">2</div><p class="mt-1">tests de parité Dart ↔ Python : sur le PC et sur un vrai téléphone</p></div>
  <div class="card tint-warning"><div class="big">RLS</div><p class="mt-1">tests SQL des règles de sécurité de la base</p></div>
</div>
<div class="flex flex-col gap-3">
  <div class="card"><h3>Ce qui est testé</h3>
    <ul>
      <li><b>ViewModels</b> : états émis par chaque Cubit / Bloc, succès et erreurs</li>
      <li><b>Domaine et widgets</b> : temps restant d'un post, épingle de la carte</li>
      <li><b>Données</b> : réponses Supabase, file de télémétrie, téléchargement des modèles</li>
      <li><b>IA</b> : chaque étape du pipeline</li>
    </ul>
  </div>
  <div class="card"><h3>Intégration continue</h3><p>À chaque PR : format, analyse statique (avertissements refusés), tests + couverture, APK. Sur <code>main</code> : release signée.</p></div>
  <div class="card dashed"><h3>Tests utilisateurs</h3><p>L'application a été testée à la main par nous deux, sur nos téléphones. Les tests SUS prévus au cahier des charges n'ont pas été réalisés.</p></div>
</div>
</div>

<!--
[0:45] Grâce aux couches, toute la logique se teste sans téléphone ni serveur.
Soyons honnêtes sur les tests utilisateurs : on n'a pas eu le temps de faire le test SUS prévu, l'app a été testée par nous deux.
-->

---
layout: center
---

<div class="kicker text-center">05 · Démo</div>

<video :src="'/demo.mp4'" poster="/maquettes/carte.png" controls class="phone mx-auto" style="height:25rem"></video>

<p class="muted text-center mt-3" style="font-size:.8rem">Vidéo de démonstration : publier une photo, vérification par l'IA, carte, détail, Pigeondex et classement.</p>

<!--
[≤ 3:00] Lancer la vidéo. Parcours : carte → bouton central → photo → vérification IA → publication → épingle sur la carte → détail, like → Pigeondex → classement et profil.
-->

---

<div class="kicker">06 · Bilan</div>

# Bilan

<div class="grid grid-cols-3 gap-4 mt-1">
  <div class="card tint-success"><div class="big" style="color:var(--success)">MVP</div><p class="mt-1">entièrement réalisé : auth, carte 24 h, caméra, détail, likes, signalements, points, Pigeondex, profil, FR/EN, erreurs</p></div>
  <div class="card tint-warning"><div class="big" style="color:var(--warning)">3 / 6</div><p class="mt-1">extensions : classements, niveaux et badges, IA sur l'appareil</p></div>
  <div class="card"><div class="big" style="color:var(--mist);font-family:Fredoka">À venir</div><p class="mt-1">notifications de proximité, mode sombre, publication hors ligne, réentraîner le modèle avec les retours</p></div>
</div>

<h3 class="mt-6">Écarts assumés par rapport au cahier des charges</h3>

- **IA** : un détecteur + un classifieur au lieu d'un seul classifieur, pour compter les pigeons.
- **Refus de l'IA** : au lieu de contester, le joueur retire les oiseaux qui ne sont pas des pigeons.
- **Classements** : 2 km / 20 km / pays / monde au lieu de quartier / ville, pour ne pas révéler où les autres publient.

<div class="text-center mt-6" style="font-family:Fredoka;font-size:1.8rem;font-weight:700">Merci ! Des questions ?</div>

<!--
[0:30] Tout le MVP et trois extensions. Les écarts sont des choix, pas des manques : chacun est justifié dans le rapport.
Merci, on prend vos questions.
-->
