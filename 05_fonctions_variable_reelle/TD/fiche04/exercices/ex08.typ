// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 8.
 // source-note: premier lot FVR, photos « Exercice 8 » : dérivées de g, régularité de f, majoration de f' et suite contractante.
// source-verification: g'=(x-1)e^x+1 ; g''=x e^x ; f''=e^x g/(e^x-1)^3.
// source-reconstruction: monotonie de f' et argument d'accroissements finis rédigés intégralement.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 8 — Dérivée bornée et itération contractante

Soient $f,g:RR_+->RR$ définies par
$
g(x)=(x-2)e^x+x+2,
$
$
f(x)=x/(e^x-1) quad "si" x>0,
quad f(0)=1.
$

== 1. Montrer que $g(x)>=0$ sur $RR_+$

On développe $g$ :
$
g(x)=x e^x-2e^x+x+2.
$
Par dérivation :
$
g'(x)=e^x+x e^x-2e^x+1
=(x-1)e^x+1.
$
$
g''(x)=e^x+x e^x-e^x=x e^x.
$

Pour tout $x>=0$, $g''(x)>=0$. Donc $g'$ est croissante sur $RR_+$.

Calculons sa valeur en $0$ :
$
g'(0)=(0-1)e^0+1=0.
$
Ainsi $g'(x)>=g'(0)=0$ pour tout $x>=0$.

Donc $g$ est croissante sur $RR_+$. Or
$
g(0)=(0-2)e^0+(0+2)=0.
$
Finalement,
$
forall x in RR_+, quad g(x)>=g(0)=0.
$

== 2. Montrer que $f$ est de classe $C^1$ ; calculer $f'(0)$

Sur $RR_+^*$, $f$ est de classe $C^1$ par quotient de fonctions de classe $C^1$, car $e^x-1!=0$. Il reste à étudier le point $0$.

=== Continuité de $f$ en $0$

Lorsque $x->0^+$, $e^x-1 "∼" x$. Donc
$
lim_(x->0^+) f(x)=lim_(x->0^+) x/(e^x-1)=1=f(0).
$
Ainsi $f$ est continue en $0$.

=== Dérivabilité à droite en $0$

Calculons le taux d'accroissement pour $x>0$ :
$
(f(x)-f(0))/x
= (x/(e^x-1)-1)/x
= (x-e^x+1)/(x(e^x-1)).
$

Le dénominateur est équivalent à $x^2$. Au numérateur, les termes constant et linéaire se compensent. On utilise donc Taylor-Lagrange jusqu'au terme en $x^2$.

Pour tout $x>0$, il existe $c in ]0,x[$ tel que
$
e^x=1+x+(e^c)/2 x^2.
$
Ainsi
$
x-e^x+1=-(e^c)/2 x^2.
$
En remplaçant le numérateur du taux d'accroissement :
$
(f(x)-f(0))/x
= (-(e^c)/2 x^2)/(x(e^x-1))
= -(e^c)/2 dot x/(e^x-1).
$

Lorsque $x->0^+$, $0<c<x$ entraîne $c->0$ par encadrement. Donc $e^c->1$. De plus, $x/(e^x-1)->1$.

Par produit,
$
lim_(x->0^+) (f(x)-f(0))/x=-1/2.
$
La limite est finie. Donc $f$ est dérivable à droite en $0$ et $f'(0)=-1/2$.

=== Continuité de $f'$ en $0$

On cherche maintenant à montrer que $lim_(x->0^+) f'(x)=f'(0)$.

Pour $x>0$, par la formule de dérivation d'un quotient :
$
f'(x)=(1(e^x-1)-x e^x)/(e^x-1)^2
= ((1-x)e^x-1)/(e^x-1)^2.
$

Le dénominateur est encore équivalent à $x^2$. On réutilise le même Taylor-Lagrange :
$
e^x=1+x+(e^c)/2 x^2, quad 0<c<x.
$

Au numérateur :
$
(1-x)e^x-1
= (1-x)(1+x+(e^c)/2 x^2)-1
$
$
= 1-x^2+(1-x)(e^c)/2 x^2-1
= x^2 ((1-x)(e^c)/2-1).
$

Ainsi,
$
f'(x)=x^2/(e^x-1)^2 dot ((1-x)(e^c)/2-1).
$
Lorsque $x->0^+$, le premier facteur tend vers $1$ et le second vers $-1/2$ puisque $c->0$.

Par produit,
$
lim_(x->0^+) f'(x)=-1/2=f'(0).
$

Donc $f'$ est continue en $0$. Finalement, $f$ est de classe $C^1$ sur $RR_+$.

== 3. Calcul de $f''$ et majoration de $abs(f')$

=== Calcul de $f''(x)$

Pour $x>0$, on reprend la dérivée de Q2 :
$
f'(x)=((1-x)e^x-1)/(e^x-1)^2.
$
On pose $u(x)=(1-x)e^x-1$ et $v(x)=(e^x-1)^2$.

$
u'(x)=-e^x+(1-x)e^x=-x e^x,
$
$
v'(x)=2e^x(e^x-1).
$
Par dérivation du quotient :
$
f''(x)=
((-x e^x)(e^x-1)^2-2e^x(e^x-1)((1-x)e^x-1))/(e^x-1)^4.
$
On factorise par $e^x(e^x-1)$ puis on simplifie :
$
f''(x)=
(e^x(-x(e^x-1)-2((1-x)e^x-1)))/(e^x-1)^3
$
$
= (e^x(-x e^x+x-2e^x+2x e^x+2))/(e^x-1)^3
$
$
= (e^x((x-2)e^x+(x+2)))/(e^x-1)^3
= (e^x g(x))/(e^x-1)^3.
$

=== Encadrement de $f'$

D'après Q1, $g(x)>=0$ sur $RR_+$. Pour $x>0$, $e^x>0$ et $(e^x-1)^3>0$. Donc $f''(x)>=0$.

Ainsi $f'$ est croissante sur $RR_+^*$ et, par continuité en $0$ (Q2), sur $RR_+$.

*Borne inférieure :* d'après Q2, $f'(0)=-1/2$. Par croissance,
$
forall x>=0, quad f'(x)>=-1/2.
$

*Borne supérieure :* calculons la limite de $f'$ en $+infinity$. On divise le numérateur et le dénominateur par $e^(2x)$ :
$
f'(x)=(e^(-x)-x e^(-x)-e^(-2x))/(1-e^(-x))^2.
$
Or $e^(-x)->0$, $e^(-2x)->0$ et $x e^(-x)->0$ par croissances comparées. Donc
$
lim_(x->+infinity) f'(x)=0.
$
Comme $f'$ est croissante et tend vers $0$, $f'(x)<=0$ pour tout $x>=0$.

Ainsi,
$
-1/2<=f'(x)<=0
quad ==> quad abs(f'(x))<=1/2.
$

== 4. Suite définie par $u_0=0$ et $u_(n+1)=f(u_n)$

On a $f(0)=1$ et $f(x)>0$ pour $x>0$. Donc $f(RR_+) subset RR_+$ et tous les termes de la suite appartiennent à $RR_+$.

=== Point fixe

On reconnaît que
$
f(ln 2)=(ln 2)/(e^(ln 2)-1)
=(ln 2)/(2-1)=ln 2.
$
Donc $ln 2$ est un point fixe de $f$.

=== Inégalité des accroissements finis

Puisque $f$ est de classe $C^1$ sur $RR_+$ et que $abs(f')<=1/2$ (Q3), l'IAF donne
$
forall x,y in RR_+, quad abs(f(x)-f(y))<=1/2 abs(x-y).
$

On choisit $x=u_n$ et $y=ln 2$. En utilisant la relation de récurrence et le point fixe :
$
abs(u_(n+1)-ln 2)
=abs(f(u_n)-f(ln 2))
<=1/2 abs(u_n-ln 2).
$

=== Récurrence

Montrons que, pour tout $n in NN$,
$
P(n): quad abs(u_n-ln 2)<=(ln 2)/2^n.
$

*Initialisation.* Pour $n=0$, $u_0=0$, donc
$
abs(u_0-ln 2)=ln 2=(ln 2)/2^0.
$
Ainsi $P(0)$ est vraie.

*Hérédité.* Supposons $P(n)$ vraie pour un entier $n>=0$ :
$
abs(u_n-ln 2)<=(ln 2)/2^n.
$
En multipliant par $1/2>0$,
$
1/2 abs(u_n-ln 2)<=(ln 2)/2^(n+1).
$
Or, d'après l'IAF,
$
abs(u_(n+1)-ln 2)<=1/2 abs(u_n-ln 2).
$
Donc
$
abs(u_(n+1)-ln 2)<=(ln 2)/2^(n+1).
$
Ainsi $P(n+1)$ est vraie.

*Conclusion.* Par récurrence,
$
forall n in NN, quad abs(u_n-ln 2)<=(ln 2)/2^n.
$

== Rappels

- Pour établir la classe $C^1$ en un point de raccordement : continuité de $f$, limite finie du taux d'accroissement, puis continuité de $f'$. La première étape est logiquement facultative si la dérivabilité est démontrée.
- Taylor-Lagrange : repérer les termes qui s'annulent et l'ordre du dénominateur. Ici le terme quadratique suffit dans les deux limites.
- $e^(ln a)=a$ pour $a>0$.
- Dérivée positive : fonction croissante. Une fonction croissante ayant une limite finie en $+infinity$ est majorée par cette limite.

*Autre méthode pour la borne supérieure de Q3 (ancienne correction).* Poser $N(x)=e^x-1-x e^x$. Alors $N(0)=0$ et $N'(x)=-x e^x<=0$ pour $x>=0$. Donc $N(x)<=0$, ce qui donne directement $f'(x)<=0$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel TD04, exercice 8 et raisonnements manuscrits. Q2 utilise Taylor-Lagrange avec reste quadratique ; Q3 utilise la croissance de $f'$ et les croissances comparées ; Q4 détaille l'IAF et la récurrence. L'ancienne méthode de majoration est conservée en rappel.
]
