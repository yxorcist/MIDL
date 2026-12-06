// source-note: TD3 imprimé 2026–2027, page 3.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 6

Les quatre formules de l'énoncé sont :

$ F_1 = forall x exists y R(x,y) $

$ F_2 = forall x forall y forall z ((R(x,y) and R(x,z)) => y=z) $

$ F_3 = forall x forall y forall z ((R(x,y) and R(z,y)) => x=z) $

$ F_4 = forall y exists x R(x,y) $

On interprète l'égalité comme l'égalité usuelle. Une relation binaire est représentée par l'ensemble des couples pour lesquels elle est vraie. Les autres couples donnent une valeur fausse.

== Question 1

Choisissons $D = {0,1,2}$ et $R^M = {(0,0),(0,1),(1,0)}$.

#table(columns: (auto, 1fr), align: (center,left),
[*Formule*], [*Raison pour laquelle elle est fausse*],
[$F_1$], [Pour $x=2$, il n'existe aucun $y$ tel que $R(x,y)$.],
[$F_2$], [$R(0,0)$ et $R(0,1)$ sont vraies, mais $0 != 1$.],
[$F_3$], [$R(0,0)$ et $R(1,0)$ sont vraies, mais $0 != 1$.],
[$F_4$], [Pour $y=2$, il n'existe aucun $x$ tel que $R(x,y)$.],
)

Cette réalisation ne satisfait aucune des quatre formules, ce qui satisfait même la lecture la plus forte de la question.

== Question 2

Un seul modèle commun suffit. Choisissons $D={0,1}$ et $R^M = {(0,0),(1,1)}$, autrement dit $R(x,y)$ est vraie si et seulement si $x=y$.

- $F_1$ : pour chaque $x$, choisir $y=x$.
- $F_2$ : si $R(x,y)$ et $R(x,z)$, alors $y=x=z$.
- $F_3$ : si $R(x,y)$ et $R(z,y)$, alors $x=y=z$.
- $F_4$ : pour chaque $y$, choisir $x=y$.

Ainsi, $M models F_1 and F_2 and F_3 and F_4$ (la conjonction des quatre formules).

== Question 3

Les modèles des quatre formules sont les graphes de bijections de $D$ dans $D$.

- $F_1$ : chaque élément possède une image.
- $F_2$ : cette image est unique.

Les deux premières conditions définissent donc une application $D -> D$.

- $F_3$ : cette application est injective (une image ne peut avoir deux antécédents distincts).
- $F_4$ : elle est surjective (chaque élément possède un antécédent).

L'application est donc bijective. Réciproquement, le graphe de toute bijection satisfait les quatre conditions.
