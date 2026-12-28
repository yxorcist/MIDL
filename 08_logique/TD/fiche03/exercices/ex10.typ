// source-note: Énoncé TD03_logique-des-predicats.pdf et notes manuscrites 11.57.42, pages 01–02
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 10 — Validité par tableaux

Pour prouver la validité d'une formule, on construit le tableau de sa négation. Si toutes les branches sont fermées, la négation est insatisfaisable, donc la formule est valide.

== 1. Inversion des quantificateurs
$ F_1=(exists x forall y P(x,y)) => (forall y exists x P(x,y)). $
$ not F_1 equiv (exists x forall y P(x,y)) and (exists y forall x not P(x,y)). $
Introduire les deux témoins frais $a,b$ : on obtient $forall y P(a,y)$ et $forall x not P(x,b)$. Instancier les deux universels respectivement par $b,a$. La branche contient $P(a,b)$ et $not P(a,b)$ : elle est fermée. Donc $F_1$ est valide.

== 2. Distribution existentielle sur la disjonction
Posons $A=exists x(P(x) or Q(x))$ et $B=(exists x P(x)) or (exists x Q(x))$. On a $F_2=A <=> B$. Le tableau de sa négation sépare deux branches :
- $A, not B$. Introduire $a$ : $P(a) or Q(a)$. De $not B$ on tire $forall x not P(x)$ et $forall x not Q(x)$, puis $not P(a), not Q(a)$. Les deux sous-branches ($P(a)$ ou $Q(a)$) se ferment.
- $B, not A$. De $not A$ on tire $forall x (not P(x) and not Q(x))$. Si $exists x P(x)$, introduire $b$ et obtenir $P(b), not P(b)$. Si $exists x Q(x)$, introduire $c$ et obtenir $Q(c), not Q(c)$. Les deux sous-branches se ferment.

Toutes les branches sont fermées, donc $F_2$ est valide.

== 3. Modus ponens universel
$ F_3=(forall x(P(x)=>Q(x))) => ((forall x P(x)) => (forall x Q(x))). $
Sa négation donne une branche contenant
$ forall x(P(x)=>Q(x)), quad forall x P(x), quad exists x not Q(x). $
Introduire un témoin $a$ pour le dernier existentiel. Instancier les universels en $a$ : le tableau contient
$ not P(a) or Q(a), quad P(a), quad not Q(a). $
Les deux sous-branches se ferment respectivement sur $P(a),not P(a)$ et $Q(a),not Q(a)$. Donc $F_3$ est valide.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD03_logique-des-predicats.pdf et notes manuscrites 11.57.42, pages 01–02. 
]
