// source-confidence: medium
// source-note: photos du lot 11.56.53, pages 22–23. Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 6 — Exercice 6 — Intégrale du logarithme moyen

Soit $f(x)=(x-1)/(ln x)$ pour $x in ]0,1[$.

== 1. Prolongement par continuité

En 1, en posant $h=1-x$, on a $ln(1-h) "∼" -h$, d'où $f(x)->1$. En 0, $x-1->-1$ et $ln x->-infinity$, donc $f(x)->0$.

On prolonge donc $f$ par continuité en posant $f(0)=0$ et $f(1)=1$.

== 2. Intégrabilité

Ce prolongement est continu sur $[0,1]$ ; ainsi $integral_0^1 f(x) dif x$ existe.

== 3. Encadrement du logarithme

Pour $0<x<1$ et $t in [x,1]$, on a $1<=1/t<=1/x$. En intégrant,
$
1-x<=-ln x<=(1-x)/x,
$
soit
$
(x-1)/x<=ln x<=x-1.
$

== 4. Changement de variable

Soient $0<epsilon<x<1$. Le changement $u=t^2$ donne
$
integral_epsilon^x t/(ln t) dif t
=integral_(epsilon^2)^(x^2) (dif u)/(ln u).
$
Par linéarité puis Chasles,
$
integral_epsilon^x f(t) dif t
=integral_(epsilon^2)^epsilon (dif t)/(ln t)
-integral_(x^2)^x (dif t)/(ln t).
$

== 5. Encadrement auxiliaire

Pour $0<y<1$ et $t in [y^2,y]$, les trois membres de l'encadrement de la question 3 sont strictement négatifs. En inversant,
$
1/(t-1)<=1/(ln t)<=t/(t-1).
$
On intègre entre $y^2$ et $y$ :
$
integral_(y^2)^y (dif t)/(t-1)
=[ln(1-t)]_(y^2)^y=-ln(1+y),
$
$
integral_(y^2)^y t/(t-1) dif t
=y-y^2-ln(1+y).
$
Ainsi, pour tout $y in ]0,1[$,
$
-ln(1+y)<=integral_(y^2)^y (dif t)/(ln t)
<=y(1-y)-ln(1+y).
$

== 6. Valeur de l'intégrale

Le théorème des gendarmes donne les limites de l'intégrale auxiliaire : 0 lorsque $y->0^+$, et $-ln 2$ lorsque $y->1^-$. Par continuité de la primitive du prolongement et la question 4,
$
integral_0^1 f(t) dif t=0-(-ln 2)=ln 2.
$

*Rectification.* Dans l'intégration de $1/(t-1)$, on prend $ln(abs(t-1))=ln(1-t)$, et la dernière limite est bien en $1^-$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits. Notes manuscrites, lot 11.56.53, pages 22–23.
]
