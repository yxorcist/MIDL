// source-confidence: medium
// source-note: photos du lot 11.56.53, pages 17–18. Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 6 — Exercice 2 — Critères de convergence des intégrales impropres

Dans chaque cas, les intégrandes sont positives sur l'intérieur de l'intervalle. On utilise les intégrales de Riemann et les critères de comparaison (TCIP).

== 1.
$
integral_0^3 (dif t)/(3-t)^(4/3)
$
est impropre en 3. Par le changement $u=3-t$, l'intégrale diverge car $4/3>=1$.

== 2.
$
integral_1^(+infinity) (ln t)/(1+t^2) dif t.
$
À l'infini, $ln(t)/(1+t^2)=o(1/t^(3/2))$ par croissance comparée. L'intégrale converge car $3/2>1$.

== 3.
$
integral_0^(+infinity) (dif t)/(e^t-1).
$
Au voisinage de 0, $e^t-1 "∼" t$, donc $1/(e^t-1) "∼" 1/t$. L'intégrale diverge en 0 et donc diverge sur $]0,+infinity[$ (à l'infini elle converge par comparaison avec $e^(-t)$).

== 4.
$
integral_0^(+infinity) (arctan t)/(t sqrt(t)(t^2+7)) dif t.
$
En 0, $arctan t "∼" t$, donc l'intégrande est équivalent à $1/(7sqrt(t))$. En $+infinity$, il est équivalent à $pi/(2t^(7/2))$. Les deux intégrales de comparaison convergent, donc l'intégrale converge.

== 5.

La lecture de l’exposant sur la photo est incertaine : il semble être $3/2$, tandis que l’équivalent manuscrit en 0 correspondrait à $5/2$. L’énoncé officiel est à vérifier. Les deux cas convergent.

$
integral_0^(+infinity) (1-cos t)/t^(3/2) dif t.
$
En 0, $1-cos t "∼" t^2/2$, donc l'intégrande est équivalent à $sqrt(t)/2$ (donc intégrable au voisinage de 0). En $+infinity$,
$
0<=(1-cos t)/t^(3/2)<=2/t^(3/2).
$
Les deux critères donnent la convergence de l'intégrale. Si l’exposant attendu était $5/2$, les comparaisons seraient $1/(2sqrt(t))$ en 0 et $2/t^(5/2)$ en $+infinity$, et la conclusion resterait identique.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits. Notes manuscrites, lot 11.56.53, pages 17–18.
]
