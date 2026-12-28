// source-confidence: medium
// source-note: photos du lot 11.56.53, pages 18–20. Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 6 — Exercice 3 — Intégrales impropres dépendant d’un paramètre

Soit $alpha in RR$. On étudie les extrémités séparément.

== 1.
$
integral_0^(+infinity) (t-sin t)/t^alpha dif t.
$
En 0, $sin t=t-t^3/6+o(t^3)$, donc l'intégrande est équivalent à $1/(6t^(alpha-3))$. La convergence locale équivaut à $alpha-3<1$, soit $alpha<4$.

En $+infinity$, $sin t$ est borné, donc $(t-sin t)/t^alpha "∼" 1/t^(alpha-1)$. La convergence équivaut à $alpha-1>1$, soit $alpha>2$.

Bilan : convergence si et seulement si $alpha in ]2,4[$.

== 2.
$
integral_0^(+infinity) e^(-alpha t)/t^alpha dif t.
$
En 0, l'intégrande est équivalent à $1/t^alpha$ : convergence si et seulement si $alpha<1$.

En $+infinity$ :
- $alpha=0$ : l'intégrande vaut 1, donc divergence.
- $alpha<0$ : l'intégrande tend vers $+infinity$, donc divergence (il est finalement supérieur à 1).
- $alpha>0$ : pour $t>=1$, $0<=e^(-alpha t)/t^alpha<=e^(-alpha t)$, dont l'intégrale converge.

Bilan : convergence si et seulement si $alpha in ]0,1[$.

== 3.
$
integral_0^4 (4-t)^(alpha+2)/t^(alpha/2) dif t.
$
En 0, l'intégrande est équivalent à $4^(alpha+2)/t^(alpha/2)$ : convergence si et seulement si $alpha<2$.

En 4, l'intégrande est équivalent à $(4-t)^(alpha+2)/4^(alpha/2)$ : convergence si et seulement si $alpha+2> -1$, soit $alpha> -3$.

Bilan : convergence si et seulement si $alpha in ]-3,2[$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits. Notes manuscrites, lot 11.56.53, pages 18–20.
]
