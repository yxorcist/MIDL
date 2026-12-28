// source-confidence: medium
// source-note: photos du lot 11.56.53, pages 16–17. Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 6 — Exercice 1 — Primitives rationnelles et intégrale impropre

La correction manuscrite permet de reconstituer les fonctions
$
f(x)=(4x+1)/(x^2+2x+10), quad g(x)=x/(x^2+6x+13).
$

== 1. Primitives

Pour $a>0$, une primitive de $1/(x^2+a^2)$ est $1/a arctan(x/a)$.

On écrit
$
f(x)= (4x+4)/((x+1)^2+9)-3/((x+1)^2+9).
$
Une primitive sur $RR$ est donc
$
F(x)=2ln((x+1)^2+9)-arctan((x+1)/3).
$
De même,
$
g(x)= (x+3)/((x+3)^2+4)-3/((x+3)^2+4),
$
d'où une primitive sur $RR$ :
$
G(x)=1/2 ln((x+3)^2+4)-3/2 arctan((x+3)/2).
$

== 2. Convergence et valeur de l'intégrale

D'après les calculs des notes, l'intégrande est $h=f-4g$. Il est continu sur $RR$. Pour $A>=-1$, posons $I(A)=integral_(-1)^A h(x) dif x$. Par le TFA,
$
I(A)&=F(A)-4G(A)-F(-1)+4G(-1) \
&=2 ln(((A+1)^2+9)/(A^2+6A+13))
-arctan((A+1)/3) \
&quad +6 arctan((A+3)/2)-F(-1)+4G(-1).
$
Lorsque $A->+infinity$, le quotient dans le logarithme tend vers 1 et les deux arc tangentes vers $pi/2$. L'intégrale converge. Comme
$
F(-1)=4ln 3, quad G(-1)=3/2 ln 2-3pi/8,
$
on obtient
$
integral_(-1)^(+infinity) h(x) dif x
=pi+6ln 2-4ln 3=pi+2ln(8/9).
$

*Rectification.* La dernière ligne des notes a perdu un facteur 2 devant le logarithme ; la valeur ci-dessus découle des primitives.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel non retrouvé ; reformulation à partir des calculs manuscrits. Notes manuscrites, lot 11.56.53, pages 16–17.
]
