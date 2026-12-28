// source-confidence: high
// source-note: photos du lot 11.56.53, pages 01–04. Énoncé TD04_fonctions-derivables.pdf vérifié dans Google Drive ; 
// source-verification: borne inférieure atteinte en 0 ; signes dans la question 7 et dérivées aux bornes précisés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 10 — Taylor–Lagrange et bijection réciproque

Soit $phi(x)=cos(2x)-x$ pour $x in RR$.

== 1. Borne inférieure de la dérivée seconde

La fonction $phi$ est de classe $C^infinity$ sur $RR$, et
$
phi'(x)=-2 sin(2x)-1, quad phi''(x)=-4 cos(2x).
$
On a $abs(phi''(x))<=4$, donc $phi''(RR)$ est non vide, minoré par $-4$. Comme $phi''(0)=-4$, sa borne inférieure est atteinte et vaut $-4$.

== 2. Minoration quadratique

Pour $x!=0$, par Taylor–Lagrange à l'ordre 1 entre $0$ et $x$, il existe $c$ strictement entre ces deux points tel que
$
phi(x)=phi(0)+x phi'(0)+x^2/2 phi''(c)
>=1-x-2 x^2.
$
L'inégalité est aussi vraie pour $x=0$. On choisit donc $a=-1$, $b=-2$.

== 3. Image de l'intervalle $I=[0,pi/2]$

Pour $x in I$, $sin(2x)>=0$, d'où $phi'(x)<=-1<0$. Ainsi $phi$ est strictement décroissante et continue sur $I$. Par le TVI,
$
J=phi(I)=[phi(pi/2),phi(0)]=[-1-pi/2,1].
$

== 4. Bijection réciproque

La restriction $f=phi|_I:I->J$ est bijective par le théorème de la bijection monotone. Sa réciproque $g:J->I$ est strictement décroissante. Comme $f'$ ne s'annule pas sur $I$, $g$ est dérivable sur l'intérieur de $J$ (aux bornes, dérivées unilatérales), et
$
forall y in J, quad g'(y)=1/(f'(g(y))).
$

== 5. Valeurs particulières

$
f(pi/4)=-pi/4, quad g(-pi/4)=pi/4,
$
$
g'(-pi/4)=1/(f'(pi/4))=-1/3.
$

== 6. Encadrement de $g(0)$

La question 2 donne
$
f(1/2)>=1-1/2-2 (1/2)^2=0.
$
Comme $g$ est décroissante, $1/2=g(f(1/2))<=g(0)$.

D'autre part, $f(pi/6)=1/2-pi/6<0$. Donc $pi/6=g(f(pi/6))>g(0)$. Finalement,
$
1/2<=g(0)<=pi/6.
$

== 7. Résolution de $g'(y)=-1/(1+sqrt(3))$

Pour $y in J$, la formule de la dérivée réciproque donne
$
g'(y)=-1/(1+sqrt(3))
<=> f'(g(y))=-1-sqrt(3)
<=> sin(2g(y))=sqrt(3)/2.
$
Or $2g(y) in [0,pi]$. Les seuls angles solutions sont $pi/3$ et $2pi/3$. Donc
$
g(y) in {pi/6,pi/3}
<=> y in {1/2-pi/6,-1/2-pi/3}.
$
Les équivalences garantissent que les deux valeurs conviennent.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD04_fonctions-derivables.pdf vérifié dans Google Drive ; Notes manuscrites, lot 11.56.53, pages 01–04. 
]
