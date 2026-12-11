#import "template.typ": *

#show: project.with(
  title: "Rapport - Pigeon Finder",
  course-name: "Advanced Mobile Applications",
  authors: (
    "Prin Jeremy",
    "Strefeler Michael"
  ),
  class: "MSE Data Science",
  years: "26-27",
  version: "v0.1"
)

#set text(lang: "fr")

// Un fichier par chapitre : chacun édite le sien sans conflit de merge.
#include "chapters/01-introduction.typ"
#include "chapters/02-analyse.typ"
#include "chapters/03-ux-ui.typ"
#include "chapters/04-architecture.typ"
#include "chapters/05-backend.typ"
#include "chapters/06-ia.typ"
#include "chapters/07-erreurs-i18n.typ"
#include "chapters/08-qualite.typ"
#include "chapters/09-bilan.typ"
#include "chapters/10-usage-ia.typ"

#pagebreak()
#counter(heading).update(0)
#set heading(numbering: "A.1")
#include "chapters/annexes.typ"
