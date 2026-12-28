// source-note: Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 04
// source-confidence: medium; énoncé reconstitué
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 3 — Arbre syntaxique et validité

== 1. Lecture de l'arbre syntaxique
La formule déduite de l'arbre manuscrit est
$ F=not ((forall x not P(x,y)) => (not forall x P(x,y))) $
$ quad => ((exists x P(x,y)) => (exists x Q(x,y))). $
La racine est une implication. Le fils gauche est une négation qui porte sur une implication entre deux formules universelles (la seconde niée). Le fils droit est une implication entre deux formules existentielles. Chaque prédicat $P,Q$ est binaire et les feuilles en sont les termes $x,y$. La variable $x$ est liée dans chaque branche ; $y$ reste libre.

== 2. Simplification et validité
Posons $H=not ((forall x not P(x,y)) => not forall x P(x,y))$.
Par dualité quantificatrice,
$ H equiv not ((forall x not P(x,y)) => exists x not P(x,y)). $
En remplaçant l'implication,
$ H equiv not ((exists x P(x,y)) or (exists x not P(x,y))). $
Ce dernier énoncé est faux dans tout domaine non vide : pour un élément quelconque, soit $P(x,y)$ est vrai, soit il est faux. Ainsi $H$ est toujours faux. L'implication ayant $H$ pour antécédent est toujours vraie, indépendamment de $Q$. Donc $F$ est valide en logique classique à domaine non vide (pour toute affectation de $y$).

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 04. La formule est reconstruite par lecture de l'arbre syntaxique ; faute d'énoncé imprimé, cette lecture reste à confirmer.
]
