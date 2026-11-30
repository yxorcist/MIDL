// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 4.
// source-note: rédaction manuscrite des trois questions.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 4 — Racines et théorème de Rolle

== 1. Nombre de racines de la dérivée

Soit $f:I->RR$ dérivable sur l'intervalle $I$.

Supposons que $f$ admette au moins $k>=2$ racines distinctes. On pose
$
x_1<x_2<dots<x_k
$
ces $k$ racines.

Pour tout $i in {1,dots,k-1}$, on a :

- $[x_i,x_(i+1)] subset I$ car $I$ est un intervalle.
- $f$ est continue sur $[x_i,x_(i+1)]$ et dérivable sur $]x_i,x_(i+1)[$.
- $f(x_i)=f(x_(i+1))=0$.

Par le théorème de Rolle,
$
exists c_i in ]x_i,x_(i+1)[, quad f'(c_i)=0.
$

Les intervalles ouverts $]x_i,x_(i+1)[$ étant deux à deux disjoints, les $c_i$ sont distincts.

Donc $f'$ admet au moins $k-1$ racines dans $I$.

== 2. Nombre de solutions de $x^n+a x+b=0$

Pour $n>=2$ et $a,b in RR$, on pose
$
h(x)=x^n+a x+b.
$

La fonction $h$ est dérivable sur $RR$ et
$
h'(x)=n x^(n-1)+a.
$

$
h'(x)=0
<=> n x^(n-1)+a=0
<=> x^(n-1)=-a/n.
$

- Si $n-1$ est pair, l'équation admet au plus deux solutions réelles.
- Si $n-1$ est impair, l'équation admet exactement une solution réelle.

Ainsi, $h'$ admet au plus deux racines.

Supposons que $h$ admette au moins quatre racines. D'après la question 1, $h'$ admettrait au moins trois racines, ce qui est impossible.

Donc $h$ admet au plus trois racines réelles.

== 3. Racines des dérivées successives de $sin(1/x)$

Soit
$
f:RR_+^* -> RR, quad f(x)=sin(1/x).
$

La fonction $f$ est de classe $cal(C)^infinity$ sur $RR_+^*$ par composition.

Lorsque $x->0^+$, $1/x->+infinity$. Le sinus, qui est périodique, s'annule à chaque multiple entier de $pi$.

Pour $x>0$,
$
f(x)=0
<=> 1/x=j pi
<=> x=1/(j pi),
quad j in NN^*.
$

En particulier,
$
f(1/(j pi))=sin(j pi)=0,
quad forall j in NN^*.
$

La suite $x_j=1/(j pi)$ étant strictement décroissante, ses termes sont distincts. Ainsi, $f$ admet une infinité de racines.

Par le théorème de Rolle, pour tout $j>=1$, il existe
$
c_j in ]x_(j+1),x_j[, quad f'(c_j)=0.
$

Ces intervalles étant deux à deux disjoints, les $c_j$ sont distincts. Donc $f'$ admet également une infinité de racines.

*Récurrence :* posons $P(n)$ : « $f^(n)$ admet une infinité de racines sur $RR_+^*$ ».

*Initialisation.* $P(1)$ est vraie d'après l'application précédente du théorème de Rolle.

*Hérédité.* Soit $n>=1$. Supposons $P(n)$ vraie et montrons $P(n+1)$.

Fixons un entier $k>=1$. Par hypothèse de récurrence, $f^(n)$ admet une infinité de racines, donc au moins $k+1$ racines distinctes.

De plus, $f^(n)$ est dérivable sur $RR_+^*$ puisque $f$ est de classe $cal(C)^infinity$.

Ainsi, $f^(n)$ vérifie les hypothèses de la question 1. Sa dérivée $f^(n+1)$ admet donc au moins $k$ racines.

Comme $k$ est arbitraire, $f^(n+1)$ admet une infinité de racines. Donc $P(n+1)$ est vraie.

Par récurrence, pour tout entier $n>=1$, $f^(n)$ admet une infinité de racines sur $RR_+^*$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel et rédaction manuscrite des trois questions.
]
