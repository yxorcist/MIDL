// Énoncé : TD04_relations-ordres.pdf, exercice 6.
// Correction condensée : résultats et justifications nécessaires.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.55em)

= TD4 — Exercice 6 — Bornes et ordres bien fondés

Rappel : $inf S$ est le plus grand des minorants et $sup S$ le plus petit des majorants. Un ordre est bien fondé si toute partie non vide possède un élément minimal.

== 1. $(NN, divides)$ — Divisibilité

On prend $0 in NN$ et $a divides b <=> exists k in NN: b=a k$.

Pour $S subset.eq NN$ :

- Les minorants sont les diviseurs communs de $S$ : $inf S="PGCD"(S)$.
- Les majorants sont les multiples communs de $S$ : $sup S="PPCM"(S)$.

Les deux bornes existent toujours. Le PGCD de $S=\{0\}$ vaut $0$. Si aucun multiple commun positif n'existe, le PPCM vaut $0$. Pour $S=emptyset$, $inf S=0$ et $sup S=1$.

*Minimum :* $1$, car $1$ divise tout entier.

*Maximum :* $0$, car tout entier divise $0$.

Ce sont les uniques éléments minimal et maximal, respectivement.

*Bien fondé : oui.* Toute partie non vide contenant un entier positif possède un plus petit entier positif, qui est minimal pour la divisibilité. Sinon, elle se réduit à $\{0\}$.

== 2. $(cal(P)(E), subset.eq)$ — Inclusion ($E$ fini)

Pour $S subset.eq cal(P)(E)$ :

$ inf S=inter.big_(X in S) X, quad sup S=union.big_(X in S) X. $

L'intersection est incluse dans toutes les parties de $S$ ; l'union les contient toutes. Ce sont respectivement le plus grand minorant et le plus petit majorant.

Pour $S=emptyset$, $inf S=E$ et $sup S=emptyset$.

*Minimum :* $emptyset$. *Maximum :* $E$. Ce sont les uniques éléments minimal et maximal, respectivement.

*Bien fondé : oui.* Toute partie non vide d'un ensemble ordonné fini possède un élément minimal.

== 3. $(RR, <=)$ — Ordre usuel

Pour $S subset.eq RR$ :

- $inf S$ existe si et seulement si $S$ est non vide et minorée.
- $sup S$ existe si et seulement si $S$ est non vide et majorée.

C'est la propriété de la borne supérieure de $RR$ (et son analogue pour la borne inférieure).

*Aucun élément minimal ni maximal :* pour tout $x in RR$, on a $x-1<x<x+1$.

*Bien fondé : non.* La partie $]0,1[$ ne possède aucun élément minimal, car pour tout $x in ]0,1[$, on a $0<x/2<x$.
