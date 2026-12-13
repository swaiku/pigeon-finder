# Présentation finale Pigeon Finder

Slides [Slidev](https://sli.dev) de la présentation finale du cours AdMoApp (environ 10 min).
Le contenu est dans `slides.md`, avec les notes orateur et le minutage de chaque slide.
Le thème est dans `style.css` et reprend les couleurs et les polices de l'app.

## Installation

Il faut Node.js 20 ou plus récent.

```sh
cd slides
npm install
```

## Lancer la présentation

```sh
npm run dev
```

Les slides s'ouvrent sur http://localhost:3030 dans n'importe quel navigateur.

- Mode présentateur (notes, minuteur, slide suivante) : http://localhost:3030/presenter
- Plein écran : touche `F`. Vue d'ensemble : touche `O`.

## Vidéo de démo

Mettre la vidéo dans `public/demo.mp4`. La slide « Démo » la lit directement.
Sans ce fichier, la slide affiche la maquette de la carte.

## Exporter en PDF

```sh
npm run export
```

Le fichier créé est `pigeon-finder.pdf`. Dans le PDF, la slide de démo affiche une image fixe à la place de la vidéo.

L'export utilise un Chromium sans interface, fourni par Playwright (`playwright-chromium`, installé par `npm install`).
Ce n'est pas nécessaire pour présenter. Si l'export indique qu'il ne trouve pas de navigateur, lancez une fois :

```sh
npx playwright install chromium
```
