// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 6.
 // source-note: premier lot FVR, photos « Exercice 6 » : polynômes P_n, récurrence, limite des dérivées en 0.
// source-verification: signe et puissance dans P_(n+1)(X) recalculés par la règle de chaîne.
// source-reconstruction: récurrence complète pour l'existence et la continuité de toutes les dérivées en 0.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 6 — Une fonction plate en $0$

On considère
$
f(x)=e^(-1/x^2) quad "si" x!=0,
quad f(0)=0.
$

== 1. Existence du polynôme

Sur $RR^*$, $f$ est de classe $cal(C)^infinity$ par composition de fonctions usuelles.

Montrons par récurrence la propriété $cal(P)(n)$ :
$
exists P_n in RR[X], quad forall x!=0, quad
f^(n)(x)=P_n(1/x)e^(-1/x^2).
$

*Initialisation.* Pour $n=0$, on a
$
f^(0)(x)=1 dot e^(-1/x^2).
$
On prend $P_0(X)=1$. Donc $cal(P)(0)$ est vraie.

*Hérédité.* Supposons $cal(P)(n)$ vraie et montrons $cal(P)(n+1)$.

Pour $x!=0$, par dérivation du produit et des fonctions composées :
$
f^(n+1)(x)
&= (f^(n)(x))' \
&= (P_n(1/x)e^(-1/x^2))' \
&= -1/x^2 P_n'(1/x)e^(-1/x^2) \
&quad + P_n(1/x) 2/x^3 e^(-1/x^2).
$

Par factorisation,
$
f^(n+1)(x)
= (-1/x^2 P_n'(1/x)+2/x^3 P_n(1/x))e^(-1/x^2).
$

Posons
$
P_(n+1)(X)=-X^2 P_n'(X)+2X^3 P_n(X).
$

Par dérivation, produit et somme de polynômes, $P_(n+1)$ est un polynôme. Ainsi,
$
f^(n+1)(x)=P_(n+1)(1/x)e^(-1/x^2).
$

Donc $cal(P)(n+1)$ est vraie.

Par récurrence, la propriété est vraie pour tout $n in NN$.

== 2. Montrer que $f in cal(C)^infinity(RR)$

Sur $RR^*$, $f$ est déjà de classe $cal(C)^infinity$. Il reste à étudier le point $0$.

Par croissances comparées, pour tout polynôme $P$,
$
lim_(x->0) P(1/x)e^(-1/x^2)=0.
$

Montrons par récurrence la propriété $cal(Q)(n)$ : « $f^(n)(0)$ existe et vaut $0$ ».

*Initialisation.* $f^(0)(0)=f(0)=0$. Donc $cal(Q)(0)$ est vraie.

*Hérédité.* Supposons $cal(Q)(n)$ vraie, c'est-à-dire que $f^(n)(0)=0$. Montrons $cal(Q)(n+1)$.

Calculons le taux d'accroissement de $f^(n)$ en $0$. D'après la question 1, pour $x!=0$,
$
(f^(n)(x)-f^(n)(0))/(x-0)
&= (P_n(1/x)e^(-1/x^2))/x \
&= 1/x P_n(1/x)e^(-1/x^2).
$

Or $X P_n(X)$ est encore un polynôme. Donc, par croissances comparées,
$
lim_(x->0) (f^(n)(x)-f^(n)(0))/x=0.
$

La limite du taux d'accroissement existe et est finie. Ainsi, $f^(n+1)(0)$ existe et vaut $0$.

Donc $cal(Q)(n+1)$ est vraie.

Par récurrence, $f$ est indéfiniment dérivable en $0$ et donc sur $RR$.

Pour tout $n in NN$, puisque $f^(n)$ est dérivable (sa dérivée $f^(n+1)$ existe), elle est continue. Il est donc inutile de tester séparément la continuité de chaque dérivée.

*Conclusion :*
$
f in cal(C)^infinity(RR)
quad "et" quad
forall n in NN, f^(n)(0)=0.
$

== À retenir

- Question 1 : la structure polynôme-exponentielle est conservée par dérivation.
- Question 2 : cette structure est réutilisée dans le taux d'accroissement à chaque ordre.
- La dérivabilité à tous les ordres garantit la continuité à tous les ordres.

Justification du résultat de croissances comparées : pour tout entier $k>=0$, $lim_(t->+infinity) t^k e^(-t^2)=0$. En posant $t=1/abs(x)$, chaque monôme de $P(1/x)e^(-1/x^2)$ tend vers $0$, donc leur somme aussi. On peut ainsi déduire, pour tout $n in NN$, que $lim_(x->0) f^(n)(x)=0$ d'après la question 1. Cette limite seule ne prouve pas l'existence de $f^(n)(0)$.

*Attention :* toutes les dérivées en $0$ sont nulles, mais $f(x)>0$ dès que $x!=0$ ; cette fonction n'est donc pas égale à sa série de Taylor au voisinage de $0$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Fiche officielle TD04, exercice 6. Les photos établissent l'idée de récurrence sur les polynômes et la domination exponentielle ; la preuve aux points de raccord est explicitée.
]
