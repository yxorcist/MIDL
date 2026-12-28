// source-note: Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 03
// source-confidence: medium; énoncé reconstitué
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 1 — Modélisation et modèles propositionnels

On note $P_A$, $P_J$, $P_Z$ les propositions « Alice va à Paris », « Julie va à Paris », « Zoé va à Paris ».

== 1. Formalisation
Les trois conditions lues dans les notes sont :
- $(P_A and P_J)=>P_Z$ ;
- $P_J=>P_A$ ;
- $P_J or P_Z$.

== 2. Satisfaction simultanée
On étudie la conjonction
$ F=((P_A and P_J)=>P_Z) and (P_J=>P_A) and (P_J or P_Z). $

Si $P_Z=0$, la dernière condition impose $P_J=1$. La deuxième impose $P_A=1$. La première devient alors $1=>0$ : contradiction.

Si $P_Z=1$, la première et la troisième condition sont toujours vraies. Il reste $P_J=>P_A$. Si $P_A=1$, tout choix de $P_J$ convient. Si $P_A=0$, il faut $P_J=0$.

#table(columns:3,align:center,
[$P_A$],[$P_J$],[$P_Z$],
[0],[0],[1],
[1],[0],[1],
[1],[1],[1])
Ces trois valuations et elles seules satisfont la conjonction. En particulier, Zoé va nécessairement à Paris si les trois conditions sont vraies.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 03. Reformulation des conditions et lecture de l'arbre ; énoncé imprimé non disponible.
]
