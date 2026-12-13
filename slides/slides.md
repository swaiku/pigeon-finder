---
theme: default
title: Pigeon Finder
info: Présentation finale · AdMoApp · MSE 26-27
author: Jérémy Prin, Michael Strefeler
colorSchema: light
fonts:
  provider: none
transition: fade
exportFilename: pigeon-finder
---

<div class="h-full grid grid-cols-[1.3fr_1fr] items-center gap-10">
<div>
  <img src="/icon.png" class="w-20 h-20 rounded-5 mb-6" style="box-shadow:var(--shadow-float)" />
  <h1 style="font-size:4.2rem;line-height:1;margin:0 0 .8rem">Pigeon Finder</h1>
  <p class="lead" style="font-size:1.35rem!important">Photographier les pigeons de sa ville, les publier sur une carte partagée et marquer des points.</p>
  <div class="flex items-center gap-3 mt-10">
    <span class="pill">Jérémy Prin</span><span class="pill">Michael Strefeler</span>
    <span class="muted" style="font-size:.9rem">AdMoApp · MSE 26-27</span>
  </div>
</div>
<div class="flex justify-center">
  <img src="/maquettes/carte.png" class="phone" style="height:27rem" />
</div>
</div>

<!--
[0:15] Bonjour, on vous présente Pigeon Finder, notre projet pour AdMoApp.
-->

---

# Une activité banale, rendue ludique

<p class="lead">On croise des pigeons tous les jours en ville. Personne ne les regarde. Pigeon Finder en fait un jeu.</p>

<div class="route mt-10">
  <div><div class="dot red">1</div><b>Photographier</b><span>les pigeons qu'on croise</span></div>
  <div><div class="dot">2</div><b>Compter</b><span>l'IA du téléphone trouve les pigeons</span></div>
  <div><div class="dot">3</div><b>Publier</b><span>sur la carte partagée, 24 h</span></div>
  <div><div class="dot teal">4</div><b>Collectionner</b><span>la photo rejoint le Pigeondex</span></div>
</div>

<div class="grid grid-cols-[1.4fr_1fr] gap-8 mt-10 items-start">
<div class="surface rows">
  <div class="row"><b>Rapide</b><span>Ouvrir l'app, viser, valider : publié en quelques secondes.</span></div>
  <div class="row"><b>Fiable</b><span>L'IA filtre avant la publication, les joueurs signalent après.</span></div>
  <div class="row"><b>Ludique</b><span>Points, niveaux, badges et classements autour de soi.</span></div>
</div>
<p class="muted" style="margin:0;font-size:.95rem">Pour les étudiants et jeunes adultes en ville, des joueurs occasionnels qui ont un téléphone en poche.</p>
</div>

<!--
[0:45] Le constat : les pigeons sont partout, personne ne les regarde. L'idée : un réseau social autour d'eux.
Trois objectifs du cahier des charges : rapide, fiable, ludique. Public : étudiants et jeunes adultes en ville.
-->

---

# Principe du jeu

<div class="grid grid-cols-[1.15fr_1fr] gap-8 mt-6 items-start">
<div class="flex flex-col gap-4">
  <div class="panel">
    <div class="flex justify-between items-baseline"><h3>Le score</h3><span class="mono muted" style="font-size:.8rem">1 240 / 1 500</span></div>
    <div class="bar mt-1 mb-4"><div style="width:82%"></div></div>
    <div class="flex items-center gap-7 mb-2" style="padding-left:.2rem">
      <div class="mpin"><i>×1</i></div>
      <p style="margin:0">Chaque pigeon dans le cadre rapporte <b>10 pts</b>, chaque like reçu <b>1 pt</b>.</p>
    </div>
    <p class="muted" style="margin:0;font-size:.88rem">Les points font monter de niveau : Pigeonneau, Roucouleur, Grand Biset.</p>
  </div>
  <div class="surface rows">
    <div class="row"><b style="min-width:6rem">24 h</b><span>Un anneau rouge autour de l'épingle se vide avec le temps. Ensuite, la photo reste dans le Pigeondex.</span></div>
    <div class="row"><b style="min-width:6rem">3 signalements</b><span>Une photo sans pigeon passée à travers l'IA est masquée et perd ses points.</span></div>
  </div>
</div>
<div>
  <h3>Contexte et capteurs</h3>
  <div class="surface rows">
    <div class="row"><b>Caméra</b><span>photo et analyse par l'IA</span></div>
    <div class="row"><b>GPS</b><span>position, carte centrée, ville et pays</span></div>
    <div class="row"><b>Heure</b><span>expiration à 24 h, badge « lève-tôt »</span></div>
    <div class="row"><b>Réseau</b><span>erreurs claires, retours IA en file hors ligne</span></div>
  </div>
</div>
</div>

<!--
[0:45] Trois règles simples. Le cours demandait d'être context-aware et d'utiliser un capteur :
on utilise la caméra, le GPS, l'heure et l'état du réseau.
-->

---

# Design system et maquettes

<div class="grid grid-cols-[1fr_1.75fr] gap-10 mt-4">
<div>
  <p class="muted" style="margin:0 0 .9rem;font-size:.92rem">Toute la palette vient de l'icône : la carte, les parcs, la rivière, le cou irisé du pigeon, l'épingle.</p>
  <div class="flex flex-col gap-2">
    <div class="sw"><i style="background:var(--night)"></i><b>night</b><span>#1F3A5F</span></div>
    <div class="sw"><i style="background:var(--pin)"></i><b>pin</b><span>#EE3350</span></div>
    <div class="sw"><i style="background:var(--iridescent)"></i><b>iridescent</b><span>#2E9C8F</span></div>
    <div class="sw"><i style="background:var(--grain)"></i><b>grain</b><span>#F6B93B</span></div>
    <div class="sw"><i style="background:var(--river)"></i><b>river</b><span>#8EC3F2</span></div>
    <div class="sw"><i style="background:var(--park)"></i><b>park</b><span>#BFDDA8</span></div>
  </div>
  <div class="mt-5" style="line-height:1.35">
    <div style="font-family:Fredoka;font-weight:700;font-size:1.5rem">Fredoka, titres</div>
    <div style="font-size:1rem">Nunito, texte courant</div>
    <div class="mono" style="font-size:.9rem">JetBrains Mono, 1 240 pts</div>
  </div>
  <div class="pills mt-4"><span class="pill">Juge honnête</span><span class="pill locked">Lève-tôt</span></div>
</div>
<div>
  <div class="grid grid-cols-3 gap-4 items-start">
    <img src="/maquettes/carte.png" class="phone" />
    <img src="/maquettes/verif-especes.png" class="phone" />
    <img src="/maquettes/classement.png" class="phone" />
  </div>
  <p class="muted mt-4" style="font-size:.88rem">Maquettes haute fidélité dans <b>Penpot</b>, puis chaque élément répété recréé en composant <code>Pf*</code> dans Flutter.</p>
</div>
</div>

<!--
[0:45] Pas de wireframes : on est partis du design system pour dessiner directement en haute fidélité dans Penpot.
La palette vient de l'icône : bleu nuit, rouge épingle, vert irisé du cou du pigeon, jaune grain.
Chaque élément répété est devenu un composant Pf dans Flutter, l'app suit donc les maquettes.
Les badges du profil : plein quand il est obtenu, en pointillés sinon. On réutilise ces formes dans ces slides.
-->

---

# Architecture et technologies

<div class="grid grid-cols-[1fr_6rem_1.25fr_6rem_1.25fr] items-center gap-y-5 mt-6">
  <div class="node ghost"><b>Capteurs</b><code>camera</code> <code>geolocator</code></div>
  <div class="link px-2">photo, position</div>
  <div class="node panel"><b>App Flutter</b>Android · iOS<br><code>flutter_bloc</code> <code>go_router</code> <code>get_it</code><br><code>flutter_map</code> + OpenStreetMap</div>
  <div class="link px-2">comptes, posts, photos</div>
  <div class="node"><b>Supabase</b>Auth par code e-mail<br>PostgreSQL + PostGIS<br>Storage · Edge Functions</div>
  <div></div><div></div>
  <div class="node"><b>2 modèles LiteRT</b>TensorFlow Lite, sur l'appareil</div>
  <div class="link px-2">modèles, retours</div>
  <div class="node"><b>pigeon-api</b>projet piaf : versions des modèles, télémétrie</div>
</div>

<div class="grid grid-cols-[1.5fr_1fr] gap-8 mt-9 items-start">
<div>
  <h3>Client : MVVM + Clean Architecture, par fonctionnalité</h3>
  <div class="grid grid-cols-[1fr_auto_1fr_auto_1fr] items-center gap-3 mt-2">
    <div class="node"><b>Présentation</b>pages, Cubit / Bloc</div>
    <span class="link" style="font-size:1rem">→</span>
    <div class="node panel"><b>Domaine</b>entités, contrats, Dart pur</div>
    <span class="link" style="font-size:1rem">←</span>
    <div class="node"><b>Données</b>Supabase, GPS, LiteRT, API</div>
  </div>
</div>
<div>
  <h3>Cubit partout, Bloc pour la carte</h3>
  <p class="muted" style="margin:0;font-size:.92rem">La carte doit contrôler le rythme de ses événements : déplacement, GPS, rafraîchissement des posts.</p>
</div>
</div>

<!--
[1:15] Trois parties. L'app Flutter porte l'interface, les capteurs et l'inférence. Supabase porte tout ce qui est partagé entre joueurs.
pigeon-api, du projet piaf d'un autre cours, fournit les modèles et reçoit les retours.
Règle : ce qui doit être juste pour tous est sur le serveur, ce qui doit être rapide est sur le téléphone.
Côté client : trois couches par fonctionnalité, les dépendances pointent vers le domaine. On peut changer Supabase ou le modèle
sans toucher aux écrans, et tester un ViewModel sans réseau. Pas de mot de passe : un code par e-mail suffit.
Aussi : Penpot, i18n FR/EN, GitHub Actions.
-->

---

# Les règles du jeu vivent sur le serveur

<p class="lead">Une app modifiée pourrait s'attribuer des points. Le client n'est donc pas digne de confiance.</p>

<div class="surface rows mt-6">
  <div class="row"><b>Score</b><span>Un <b>trigger</b> calcule les points à l'insertion (10 par pigeon) et refuse un 21<sup>e</sup> post dans l'heure.</span></div>
  <div class="row"><b>Modération</b><span>Un seul like ou signalement par joueur. Au 3<sup>e</sup> signalement, un trigger masque le post et retire ses points.</span></div>
  <div class="row"><b>Expiration</b><span>Pas de tâche planifiée : chaque lecture (<b>RLS</b>, Storage, requêtes) ignore les posts de plus de 24 h.</span></div>
</div>

<h3 class="mt-9">Une publication, étape par étape</h3>

<div class="route mt-3">
  <div><div class="dot red">1</div><b>Upload</b><span>photo dans <code>photos</code></span></div>
  <div><div class="dot">2</div><b>Insertion</b><span>dans <code>posts</code></span></div>
  <div><div class="dot">3</div><b>Trigger</b><span>auteur, date, points, limite</span></div>
  <div><div class="dot">4</div><b>RLS</b><span>post et photo au nom du joueur</span></div>
  <div><div class="dot teal">5</div><b>Carte</b><span>rechargée</span></div>
</div>

<!--
[0:45] Tout ce qui touche au score, à la modération et à la visibilité est dans PostgreSQL : triggers, fonctions et politiques RLS.
Le schéma est versionné en migrations SQL.
Si on a le temps : le classement (2 km, 20 km, pays, monde) est centré sur le dernier post du joueur, jamais sur une position envoyée
par le client, sinon on pourrait retrouver où un autre joueur a publié. Deux Edge Functions : suppression du compte et copie des photos d'entraînement.
-->

---

# Compter les pigeons sur le téléphone

<div class="grid grid-cols-[1.7fr_1fr] gap-10 mt-4">
<div>
  <div class="route mt-4">
    <div><div class="dot">1</div><b>Photo</b><span>orientation EXIF</span></div>
    <div><div class="dot">2</div><b>Letterbox</b><span class="mono">512×512</span></div>
    <div><div class="dot teal">3</div><b>Détecteur</b><span>boîtes d'oiseaux</span></div>
    <div><div class="dot">4</div><b>Recadrage</b><span class="mono">+15 %</span></div>
    <div><div class="dot teal">5</div><b>Classifieur</b><span>biset, ramier, tourterelle, autre</span></div>
  </div>
  <div class="flex gap-2 mt-6 justify-center">
    <span class="chip solid">biset 96 %</span><span class="chip solid">biset 94 %</span><span class="chip solid warn">incertain 52 %</span>
  </div>
  <div class="grid grid-cols-2 gap-6 mt-8">
    <div><h3>Fidèle à la référence</h3><p class="muted" style="margin:0;font-size:.92rem">Pipeline réécrit en Dart depuis le script Python de piaf, testé contre lui sur PC et sur téléphone.</p></div>
    <div><h3>Humain dans la boucle</h3><p class="muted" style="margin:0;font-size:.92rem">Le joueur retire d'une touche un oiseau qui n'est pas un pigeon. Ses corrections reviennent à piaf.</p></div>
  </div>
</div>
<div class="flex justify-center">
  <img src="/maquettes/verif-especes.png" class="phone" style="height:24rem" />
</div>
</div>

<!--
[0:45] Les modèles viennent de piaf, un projet de MachLeData. Notre travail ici : l'exécution sur le téléphone.
Deux étapes plutôt qu'un classifieur : on veut compter les pigeons, pas seulement dire s'il y en a.
Le point délicat a été la fidélité : un pixel de différence dans la préparation change le résultat.
Si on a le temps : inférence dans un isolate, modèles mis à jour depuis pigeon-api sans nouvelle version de l'app.
-->

---

# Tests et qualité

<p class="lead">Grâce aux couches, toute la logique se teste sans téléphone ni serveur.</p>

<div class="grid grid-cols-[1.25fr_1fr] gap-8 mt-6 items-start">
<div class="surface rows">
  <div class="row"><b>ViewModels</b><span>états émis par chaque Cubit / Bloc, succès et erreurs</span></div>
  <div class="row"><b>Domaine, widgets</b><span>temps restant d'un post, épingle de la carte</span></div>
  <div class="row"><b>Données</b><span>Supabase, file de télémétrie, modèles, avec de faux repositories écrits à la main</span></div>
  <div class="row"><b>IA</b><span>chaque étape, et parité Dart ↔ Python sur PC et sur téléphone</span></div>
  <div class="row"><b>Base</b><span>tests SQL des règles RLS</span></div>
  <div class="row"><b>Total</b><span>tests automatisés Flutter</span><span class="val">111</span></div>
</div>
<div class="flex flex-col gap-5">
  <div class="panel">
    <h3>À chaque pull request</h3>
    <div class="pills mt-2">
      <span class="pill" style="background:var(--paper);color:var(--night)">format</span>
      <span class="pill" style="background:var(--paper);color:var(--night)">analyse stricte</span>
      <span class="pill" style="background:var(--paper);color:var(--night)">tests + couverture</span>
      <span class="pill" style="background:var(--paper);color:var(--night)">APK</span>
    </div>
    <p class="muted" style="margin:.8rem 0 0;font-size:.88rem">Sur <code>main</code> : release signée.</p>
  </div>
  <div>
    <span class="pill locked">Tests SUS</span>
    <p class="muted" style="margin:.5rem 0 0;font-size:.92rem">Prévus au cahier des charges, pas réalisés. L'app a été testée à la main par nous deux, sur nos téléphones.</p>
  </div>
</div>
</div>

<!--
[0:45] Grâce aux couches, toute la logique se teste sans téléphone ni serveur.
Soyons honnêtes sur les tests utilisateurs : on n'a pas eu le temps de faire le test SUS prévu, l'app a été testée par nous deux.
-->

---

<div class="h-full flex flex-col items-center justify-center gap-8">
  <div class="fab" style="width:5rem;height:5rem"></div>
  <h1 style="font-size:7rem;margin:0">Démo</h1>
</div>

<!--
[≤ 3:00] Passer sur le téléphone pour la démo en direct. Parcours : carte → bouton central → photo → vérification IA → publication → épingle sur la carte → détail, like → Pigeondex → classement et profil.
-->

---

# Bilan

<div class="grid grid-cols-[1.25fr_1fr] gap-10 mt-4">
<div>
  <h3 style="color:var(--success)">✓ Réalisé</h3>
  <p class="muted" style="margin:.2rem 0 .4rem;font-size:.9rem"><b style="color:var(--night)">Tout le MVP</b></p>
  <div class="pills">
    <span class="pill">Auth</span><span class="pill">Carte 24 h</span><span class="pill">Caméra</span><span class="pill">Détail</span><span class="pill">Likes</span><span class="pill">Signalements</span><span class="pill">Points</span><span class="pill">Pigeondex</span><span class="pill">Profil</span><span class="pill">FR / EN</span><span class="pill">Erreurs</span>
  </div>
  <p class="muted" style="margin:1rem 0 .4rem;font-size:.9rem"><b style="color:var(--night)">3 extensions sur 6</b></p>
  <div class="pills">
    <span class="pill">Classements</span><span class="pill">Niveaux et badges</span><span class="pill">IA sur l'appareil</span>
  </div>
  <div class="mt-8"><h3 style="color:var(--mist)">Non réalisé</h3></div>
  <div class="pills">
    <span class="pill locked">Notifications de proximité</span><span class="pill locked">Mode sombre</span><span class="pill locked">Flutter Web</span>
  </div>
</div>
<div>
  <h3>Écarts assumés</h3>
  <div class="surface rows">
    <div class="row"><b style="min-width:5.5rem">IA</b><span>Détecteur + classifieur au lieu d'un classifieur seul, pour compter les pigeons.</span></div>
    <div class="row"><b style="min-width:5.5rem">Refus</b><span>Au lieu de contester, le joueur retire les oiseaux qui ne sont pas des pigeons.</span></div>
    <div class="row"><b style="min-width:5.5rem">Classement</b><span>2 km, 20 km, pays, monde au lieu de quartier et ville, pour ne pas révéler où les autres publient.</span></div>
  </div>
</div>
</div>

<!--
[0:30] Tout le MVP et trois extensions sur six. Pas faits : notifications de proximité, mode sombre, Flutter Web.
Les écarts sont des choix, pas des manques : chacun est justifié dans le rapport.
À venir aussi : publication hors ligne, réentraîner le modèle avec les retours des joueurs.
-->

---

<div class="h-full flex flex-col items-center justify-center text-center">
  <img src="/icon.png" class="w-24 h-24 rounded-6 mb-8" style="box-shadow:var(--shadow-float)" />
  <h1 style="font-size:5rem;margin:0 0 1rem">Merci</h1>
  <p class="lead" style="font-size:1.5rem!important;margin:0 auto">Des questions ?</p>
  <div class="flex gap-3 mt-10"><span class="pill">Jérémy Prin</span><span class="pill">Michael Strefeler</span></div>
</div>

<!--
Merci, on prend vos questions.
-->
