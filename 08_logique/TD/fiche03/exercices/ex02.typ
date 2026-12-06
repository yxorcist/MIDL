// source-note: TD3 imprimé 2026–2027, page 1, exercice 2. Correction vérifiée sur l'énoncé.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 2 — Modélisation en logique des prédicats

== Symboles de l'énoncé

Les constantes $o$, $r$ et $g$ représentent respectivement Olivier, Raoul et Germinal.

#table(columns: (auto, 1fr), align: (center, left),
[*Prédicat*], [*Interprétation*],
[$R(y)$], [$y$ est un roman.],
[$H(x)$], [$x$ est un être humain.],
[$E(x,y)$], [$x$ a écrit $y$.],
[$L(x,y)$], [$x$ a lu $y$.],
[$"="(x,y)$], [$x$ est égal à $y$.],
)

On emploie la notation usuelle $x=y$ pour le prédicat d'égalité, et $x != y$ pour $not (x=y)$.

== Schémas à retenir

#table(columns: (1fr, 1fr), align: (left, center),
[*Énoncé*], [*Formule*],
[Il existe un $A$ qui est $B$.], [$exists x (A(x) and B(x))$],
[Tous les $A$ sont $B$.], [$forall x (A(x) => B(x))$],
[Certains $A$ ne sont pas $B$.], [$exists x (A(x) and not B(x))$],
[Aucun $A$ n'est $B$.], [$forall x (A(x) => not B(x))$],
)

Pour restreindre le domaine à une catégorie, on emploie une conjonction avec le quantificateur existentiel et une implication avec le quantificateur universel. Écrire $forall x (A(x) and B(x))$ imposerait notamment que tout objet du domaine soit un $A$.

== Question 1

Olivier a lu Germinal.

$ L(o,g) $

== Question 2

Quelqu'un a lu Germinal.

$ exists x (H(x) and L(x,g)) $

Il existe un être humain qui a lu Germinal.

== Question 3

Tout le monde a lu Germinal.

$ forall x (H(x) => L(x,g)) $

Pour tout objet, s'il s'agit d'un être humain, alors il a lu Germinal.

== Question 4

Tout le monde n'a pas lu Germinal.

Au sens de « ce n'est pas tout le monde qui a lu Germinal » :

$ not forall x (H(x) => L(x,g)) $

Par négation du quantificateur et de l'implication, cette formule est équivalente à :

$ exists x (H(x) and not L(x,g)) $

L'énoncé français est ambigu. S'il signifie plutôt « personne n'a lu Germinal », la traduction est :

$ forall x (H(x) => not L(x,g)) $

Ces deux lectures ne sont pas équivalentes. La première est la négation de la question 3.

== Question 5

Quelqu'un n'a pas lu Germinal.

$ exists x (H(x) and not L(x,g)) $

== Question 6

Olivier a lu un roman.

$ exists x (R(x) and L(o,x)) $

Attention : $o$ désigne Olivier ; $r$ désigne Raoul.

== Question 7

Olivier a lu exactement deux romans.

$ exists x exists y (R(x) and R(y) and x != y and L(o,x) and L(o,y) \\ quad and forall z ((R(z) and L(o,z)) => (z=x or z=y))) $

La première partie impose l'existence de deux romans distincts lus par Olivier. La dernière condition impose que tout roman lu par Olivier soit l'un de ces deux romans. Sans cette dernière condition, on exprimerait seulement « au moins deux romans ».

== Question 8

Germinal a été écrit par Raoul.

$ E(r,g) $

L'ordre des arguments est important : le premier est l'auteur, le second est l'œuvre.

== Question 9

Olivier a lu tous les romans de Raoul.

$ forall x ((R(x) and E(r,x)) => L(o,x)) $

La restriction porte uniquement sur les romans écrits par Raoul. Cette formule n'impose pas qu'il en ait écrit au moins un.
