// source-confidence: medium
// source-note: photos du lot 11.56.53, pages 20–21. Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 6 — Exercice 4 — Intégrales de Bertrand

Pour $alpha,beta in RR$, on étudie
$
I_(alpha,beta)=integral_2^(+infinity) (dif t)/(t^alpha (ln t)^beta).
$

== 1. Cas $alpha<1$

Par croissance comparée,
$
(1/t) / (1/(t^alpha (ln t)^beta))
= (ln t)^beta/t^(1-alpha) -> 0.
$
L'intégrande est supérieur à $1/t$ à partir d'un certain rang. Comme $integral_2^(+infinity) (dif t)/t$ diverge, $I_(alpha,beta)$ diverge.

== 2. Cas $alpha>1$

Choisissons $gamma=(alpha+1)/2 in ]1,alpha[$. Par croissance comparée,
$
(1/(t^alpha (ln t)^beta)) / (1/t^gamma)
= t^(gamma-alpha)/(ln t)^beta->0.
$
L'intégrale de comparaison converge car $gamma>1$. Donc $I_(alpha,beta)$ converge.

== 3. Cas $alpha=1$

Posons $u=ln t$. Une primitive de $1/(t(ln t)^beta)$ est
$
F_beta(t)=cases((ln t)^(1-beta)/(1-beta) "si" beta!=1,
ln(ln t) "si" beta=1).
$
Par définition de l'intégrale impropre, la convergence équivaut à l'existence d'une limite finie de $F_beta$ en $+infinity$, soit $beta>1$.

Ainsi $I_(alpha,beta)$ converge exactement lorsque $alpha>1$, ou lorsque $alpha=1$ et $beta>1$.

== 4. Fragment manuscrit : comparaison série–intégrale

Les notes montrent seulement que pour $alpha,beta>0$, la fonction $t|->1/(t^alpha (ln t)^beta)$ est positive et décroissante sur $[2,+infinity[$.

*Complément déduit, non transcrit.* Si la question porte sur la série de Bertrand, le théorème de comparaison série–intégrale permet alors de conclure que $sum_(n=2)^(+infinity) 1/(n^alpha (ln n)^beta)$ converge dans les mêmes cas que l'intégrale. L'énoncé et la fin de la question 4 ne figurent pas dans les notes.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits. Notes manuscrites, lot 11.56.53, pages 20–21.
]
