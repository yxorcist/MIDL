#import "../../style.typ": *

// source-confidence: high
// source-note: quinze photographies du CM FVR (« II. Fonctions dérivables » et « Taylor–Lagrange »), communiquées en deux lots.
// source-note: 2026-11-30 est la date de classement dérivée des noms des photos, et non une date de séance vérifiée.
// source-note: contenu retranscrit, organisé par thème, sans supposer que l'ordre d'envoi des images est l'ordre des pages.
// source-note: définitions, règles de calcul, extrema, Rolle, TAF, régularité C^k, prolongement, réciproque, Taylor–Young et Taylor–Lagrange.
// source-correction: sur une photographie, la dérivée de 1/g est écrite sans le signe moins. Formule corrigée et explicitement signalée.
// source-verification: hypothèses des théorèmes et preuves précisées ; compléments reconstitués signalés dans les remarques.
// source-uncertainty: les dates exactes et les frontières entre séances ne sont pas visibles.

#align(center)[
  #text(size: 18pt, weight: "bold")[CM — Notes sur les fonctions dérivables]
  #v(0.2em)
  #text(size: 10pt)[Date de classement : 30/11/2026 (date réelle des séances non établie)]
]
#line(length: 100%)
#v(0.7em)

= Définition du nombre dérivé

#definition(title: "Dérivabilité en un point")[
  Soient $I$ un intervalle, $a$ un point intérieur à $I$ et $f:I -> RR$.

  La fonction $f$ est *dérivable en $a$* si le taux d'accroissement admet une limite finie :

  $
  lim_(x -> a) (f(x)-f(a))/(x-a) = ell in RR.
  $

  On note cette limite $f'(a)$. La fonction $a mapsto f'(a)$, lorsqu'elle est définie, est appelée *fonction dérivée*.
]

#definition(title: "Dérivées unilatérales")[
  Lorsque $f$ est définie sur un voisinage à droite de $a$, la dérivée à droite est

  $
  f'_d(a)=lim_(x -> a^+) (f(x)-f(a))/(x-a),
  $

  à condition que la limite soit finie. On définit de même la dérivée à gauche $f'_g(a)$ avec $x -> a^-$.

  Si $a$ est intérieur à $I$, alors $f$ est dérivable en $a$ si et seulement si *les deux dérivées unilatérales existent et sont égales*.
]

#proposition(title: "Dérivabilité implique continuité")[
  Si $f$ est dérivable en $a$, alors $f$ est continue en $a$.
]

#proof[
  Pour $x != a$,

  $
  f(x)=f(a)+(x-a)(f(x)-f(a))/(x-a).
  $

  Si $x -> a$, le quotient tend vers $f'(a)$ et le facteur $x-a$ tend vers $0$. Par produit des limites, $f(x) -> f(a)$.
]

#remark[
  La réciproque est fausse. $f(x)=abs(x)$ est continue en $0$, mais

  $
  lim_(x -> 0^+) (abs(x)-0)/x=1,
  quad
  lim_(x -> 0^-) (abs(x)-0)/x=-1.
  $

  Les deux dérivées unilatérales sont distinctes : $f$ n'est pas dérivable en $0$.
]

= Opérations et dérivées

#proposition(title: "Règles de dérivation")[
  Soient $f,g$ dérivables en $a$, et $lambda in RR$. Alors

  $
  (lambda f)'(a)=lambda f'(a),
  $
  $
  (f+g)'(a)=f'(a)+g'(a),
  $
  $
  (f g)'(a)=f'(a)g(a)+f(a)g'(a).
  $

  Si $g(a)!=0$, alors

  $
  (1/g)'(a)=-g'(a)/(g(a))^2,
  $
  $
  (f/g)'(a)=(f'(a)g(a)-f(a)g'(a))/(g(a))^2.
  $
]

#warning[
  *Correction du manuscrit.* Une photographie omet le signe $-$ dans la dérivée de $1/g$. La formule correcte est *$(1/g)'=-g'/g^2$*.
]

== Règle de composition

#proposition(title: "Dérivée d'une composée")[
  Si $f$ est dérivable en $a$ et $g$ dérivable en $f(a)$, alors $g compose f$ est dérivable en $a$, et

  $
  (g compose f)'(a)=g'(f(a)) f'(a).
  $
]

#proof[
  Le raisonnement des notes décompose le taux d'accroissement en deux facteurs :

  $
  (g(f(x))-g(f(a)))/(x-a)
  =
  (g(f(x))-g(f(a)))/(f(x)-f(a))
  (f(x)-f(a))/(x-a),
  $

  lorsque $f(x)!=f(a)$.

  Pour éviter une division par zéro si $f(x)=f(a)$ pour certains $x$, on définit

  $
  r(y)=cases(
    (g(y)-g(f(a)))/(y-f(a)) & "si" y!=f(a),
    g'(f(a)) & "si" y=f(a)
  ).
  $

  La fonction $r$ est continue en $f(a)$ par dérivabilité de $g$. Le quotient de la composée s'écrit alors *pour tout $x!=a$* :

  $
  (g(f(x))-g(f(a)))/(x-a)
  =
  r(f(x)) (f(x)-f(a))/(x-a).
  $

  Or $f(x)->f(a)$ par continuité de $f$ et $r(f(x))->g'(f(a))$. La limite du produit donne le résultat.
]

= Fonction réciproque et dérivée de la réciproque

#proposition(title: "Réciproque d'une fonction continue strictement monotone")[
  Soit $I$ un intervalle et $f:I->RR$ une fonction continue et strictement monotone.

  Alors $f$ est une bijection de $I$ sur l'intervalle $f(I)$. Sa fonction réciproque

  $
  g=f^(-1):f(I)->I
  $

  est *continue et strictement monotone*, dans le même sens que $f$.
]

== Idée de la preuve de continuité

#proof[
  Soit $y=f(a) in f(I)$, et soit une suite $y_n in f(I)$ avec $y_n->y$. Posons $x_n=g(y_n)$.

  Si $x_n$ ne converge pas vers $a$, alors une sous-suite reste à distance au moins $epsilon>0$ de $a$. On peut en extraire une sous-suite dont tous les termes sont soit au moins $a+epsilon$, soit au plus $a-epsilon$.

  Dans le cas où $f$ est strictement croissante, les images de cette sous-suite sont respectivement minorées par $f(a+epsilon)>f(a)$ ou majorées par $f(a-epsilon)<f(a)$, dès lors que ces points appartiennent à $I$.

  Cela contredit $f(x_n)=y_n->f(a)$. Le cas décroissant s'obtient par inversion des inégalités. Donc $x_n->a$ et la réciproque est continue.
]

#proposition(title: "Dérivée de la réciproque")[
  Supposons en outre $f$ dérivable et

  $
  forall t in I,quad f'(t)!=0.
  $

  Alors $g=f^(-1)$ est dérivable sur $f(I)$ (avec dérivées unilatérales aux éventuelles extrémités), et pour $y in f(I)$,

  $
  g'(y)=1/(f'(g(y))).
  $
]

#proof[
  Soient $y_0 in f(I)$ et $x_0=g(y_0)$. Pour $y!=y_0$, injectivité de $g$ et réciprocité donnent

  $
  (g(y)-g(y_0))/(y-y_0)
  =
  1/((f(g(y))-f(x_0))/(g(y)-x_0)).
  $

  Puisque $g$ est continue en $y_0$, on a $g(y)->x_0$ lorsque $y->y_0$. Le dénominateur tend vers $f'(x_0)!=0$ ; la limite vaut son inverse.
]

#remark[
  On retrouve la formule en dérivant formellement $f(g(y))=y$ : la règle de composition donne $f'(g(y))g'(y)=1$. Cette démonstration rapide suppose toutefois que $g$ est déjà dérivable ; la preuve par le taux d'accroissement établit son existence.
]

== Exemple — Exponentielle et logarithme

L'exponentielle

$
f:RR -> ]0,+oo[,quad f(t)=e^t
$

est strictement croissante et dérivable, avec $f'(t)=e^t>0$. Sa bijection réciproque est le logarithme

$
g:]0,+oo[ -> RR,quad g(x)=ln(x).
$

Par le théorème,

$
g'(x)=1/(e^(ln(x)))=1/x.
$

== Exemple — Tangente et arctangente

Sur l'intervalle $]-pi/2,pi/2[$, la fonction $tan$ est strictement croissante et bijective sur $RR$. Sa réciproque est $arctan$.

Comme

$
tan'(t)=1+tan^2(t),
$

on obtient

$
arctan'(x)=1/(1+tan^2(arctan(x)))=1/(1+x^2).
$

= Extrema locaux et théorème de Fermat

#definition(title: "Extremum local")[
  Soit $a$ un point intérieur à l'intervalle $I$.

  La fonction $f$ possède un *maximum local* en $a$ s'il existe $delta>0$ tel que, pour tout $x in I$ avec $abs(x-a)<delta$,

  $
  f(x)<=f(a).
  $

  Elle possède un *minimum local* en $a$ si, dans les mêmes conditions, $f(x)>=f(a)$.

  Un *extremum local* est un maximum ou un minimum local.
]

#proposition(title: "Condition nécessaire d'extremum intérieur")[
  Si $a$ est intérieur au domaine, $f$ est dérivable en $a$ et $f$ admet un extremum local en $a$, alors

  $
  f'(a)=0.
  $
]

#proof[
  Supposons un maximum local. Pour $x>a$ assez proche de $a$, on a $f(x)-f(a)<=0$ et $x-a>0$ ; le taux d'accroissement est donc négatif ou nul. Il en résulte $f'(a)<=0$.

  Pour $x<a$, les signes du numérateur et du dénominateur sont tous deux non positifs, donc le taux d'accroissement est positif ou nul. À la limite, $f'(a)>=0$.

  D'où $f'(a)=0$. Pour un minimum local, on applique le raisonnement à $-f$.
]

#remark[
  La réciproque est fausse : $f(x)=x^3$ vérifie $f'(0)=0$ mais n'a pas d'extremum local en $0$.
]

= Théorème de Rolle

#theorem(title: "Théorème de Rolle")[
  Soient $a<b$. Si $f:[a,b]->RR$ est continue sur $[a,b]$, dérivable sur $]a,b[$ et satisfait $f(a)=f(b)$, alors

  $
  exists c in ]a,b[,quad f'(c)=0.
  $
]

#proof[
  Si $f$ est constante, sa dérivée est nulle partout à l'intérieur du segment.

  Sinon, comme $f$ est continue sur le compact $[a,b]$, le théorème des bornes atteintes garantit un minimum et un maximum.

  Puisque $f$ n'est pas constante mais $f(a)=f(b)$, au moins une des deux valeurs extrêmes diffère de la valeur commune des extrémités. Elle est alors atteinte en un point $c$ *strictement intérieur* à $[a,b]$.

  En ce point, $f$ possède un extremum local. D'après la proposition précédente, $f'(c)=0$.
]

= Théorème des accroissements finis

#theorem(title: "Théorème des accroissements finis (TAF)")[
  Si $f:[a,b]->RR$ est continue sur $[a,b]$ et dérivable sur $]a,b[$, avec $a<b$, alors il existe $c in ]a,b[$ tel que

  $
  f(b)-f(a)=f'(c)(b-a).
  $
]

#proof[
  On ramène le problème à Rolle en considérant la différence entre $f$ et la droite joignant les points $(a,f(a))$ et $(b,f(b))$ :

  $
  h(x)=f(x)-f(a)-(f(b)-f(a))/(b-a)(x-a).
  $

  Cette fonction est continue sur $[a,b]$, dérivable sur $]a,b[$, et vérifie $h(a)=h(b)=0$.

  Par Rolle, il existe $c in ]a,b[$ tel que

  $
  h'(c)=f'(c)-(f(b)-f(a))/(b-a)=0.
  $

  On réarrange l'égalité pour obtenir la formule annoncée.
]

== Corollaire — Signe de la dérivée et monotonie

#proposition[
  Soit $f:I->RR$ dérivable sur un intervalle $I$.

  - Si $f'(x)>=0$ pour tout $x in I$, alors $f$ est croissante sur $I$.
  - Si $f'(x)<=0$ pour tout $x in I$, alors $f$ est décroissante sur $I$.
  - Si $f'(x)>0$ partout, alors $f$ est strictement croissante ; si $f'(x)<0$ partout, elle est strictement décroissante.
  - Si $f$ est croissante et dérivable, alors $f'(x)>=0$ pour tout point intérieur $x$ du domaine.
]

#proof[
  Si $x<y$ sont deux points de $I$, le TAF fournit un $c in ]x,y[$ tel que

  $
  f(y)-f(x)=f'(c)(y-x).
  $

  Le signe de cette différence est celui de $f'(c)$, car $y-x>0$. Pour la réciproque (croissance implique dérivée non négative), on passe à la limite dans les taux d'accroissement, tous non négatifs.
]

== Corollaire — Majoration de la dérivée et Lipschitzianité

#proposition[
  Si $f$ est dérivable sur l'intervalle $I$ et qu'il existe $M>=0$ tel que

  $
  forall t in I,quad abs(f'(t))<=M,
  $

  alors, pour tous $x,y in I$,

  $
  abs(f(x)-f(y))<=M abs(x-y).
  $
]

#proof[
  Pour $x!=y$, le TAF donne un $c$ strictement compris entre $x$ et $y$ tel que

  $
  f(x)-f(y)=f'(c)(x-y).
  $

  En valeur absolue, on obtient immédiatement l'inégalité. Le cas $x=y$ est trivial.
]

= Régularité de classe $C^k$

#definition(title: "Classes $C^0$, $C^1$, $C^k$ et $C^infinity$")[
  - $f$ est de classe $C^0$ sur $I$ si elle est continue sur $I$.
  - $f$ est de classe $C^1$ sur $I$ si elle est dérivable sur $I$ et sa dérivée $f'$ est continue.
  - Pour $n>=2$, $f$ est de classe $C^n$ sur $I$ si elle admet des dérivées jusqu'à l'ordre $n$ et si $f^(n)$ est continue sur $I$.
  - $f$ est de classe $C^infinity$ sur $I$ si elle est de classe $C^n$ pour tout entier $n>=0$.
]

#definition(title: "Prolongement de classe $C^1$")[
  Soit $f:]a,b]->RR$ (ou une fonction définie sur $[a,b]$ dont on cherche la dérivabilité à droite en $a$).

  On appelle *prolongement de classe $C^1$* un prolongement de $f$ à l'extrémité $a$ qui est dérivable à droite en $a$ et dont la dérivée ainsi prolongée est continue à droite en $a$.
]

#proposition(title: "Limite de la dérivée au bord")[
  Soit $f:[a,b]->RR$ continue sur $[a,b]$ et dérivable sur $]a,b]$. Si

  $
  lim_(x->a^+)f'(x)=ell in RR,
  $

  alors $f$ est dérivable à droite en $a$ et $f'_d(a)=ell$. En particulier, $f'$ se prolonge continûment en $a$.
]

#proof[
  Pour $x in ]a,b]$, le TAF sur $[a,x]$ donne un point $c_x in ]a,x[$ tel que

  $
  (f(x)-f(a))/(x-a)=f'(c_x).
  $

  Comme $a<c_x<x$, on a $c_x->a^+$ quand $x->a^+$. Par l'hypothèse, $f'(c_x)->ell$. Le taux d'accroissement tend donc vers $ell$.
]

#remark[
  *La réciproque est fausse.* Soit $f(0)=0$ et, pour $x!=0$,

  $
  f(x)=x^2 sin(1/x).
  $

  Par $abs(f(x))<=x^2$, la fonction est continue en $0$. Son taux d'accroissement est $x sin(1/x)->0$, donc $f'(0)=0$.

  Pourtant, pour $x!=0$,

  $
  f'(x)=2x sin(1/x)-cos(1/x),
  $

  et cette dérivée n'a pas de limite en $0$ : le cosinus oscille. La fonction est dérivable en $0$, mais *n'est pas de classe $C^1$ en $0$*.
]

= Formules de Taylor

== Taylor–Young

#theorem(title: "Formule de Taylor–Young à l'ordre $n$ en $a$")[
  Lorsque $f$ possède la régularité suffisante à l'ordre $n$ au voisinage de $a$ (en particulier si $f$ est de classe $C^n$), on a

  $
  f(x)
  =sum_(k=0)^n f^(k)(a)/k! (x-a)^k
  +o((x-a)^n)
  quad (x->a).
  $
]

#remark[
  Le terme $o((x-a)^n)$ est un *reste asymptotiquement négligeable* devant $(x-a)^n$. La formule est locale, au voisinage de $a$.
]

== Taylor–Lagrange

#theorem(title: "Formule de Taylor–Lagrange à l'ordre $n$")[
  Soient $a<b$, $n in NN$ et $f:[a,b]->RR$ de classe $C^n$ sur $[a,b]$, telle que $f^(n+1)$ existe sur $]a,b[$.

  Alors il existe $c in ]a,b[$ tel que

  $
  f(b)
  =sum_(k=0)^n f^(k)(a)/k! (b-a)^k
  +f^(n+1)(c)/(n+1)! (b-a)^(n+1).
  $
]

#remark[
  Les photographies donnent aussi la formule de $a$ vers $b$ lorsque l'ordre des extrémités est inversé. Le raisonnement reste identique après échange des bornes, avec le signe des puissances correctement conservé.
]

== Preuve de Taylor–Lagrange par Rolle

#proof[
  Fixons $n in NN$ et posons, pour $t in [a,b]$,

  $
  F_alpha(t)
  = f(b)
  -sum_(k=0)^n f^(k)(t)/k! (b-t)^k
  -alpha/(n+1)! (b-t)^(n+1).
  $

  La fonction est continue sur $[a,b]$ et dérivable sur $]a,b[$.

  On a $F_alpha(b)=0$. On choisit $alpha$ pour que $F_alpha(a)=0$ également :

  $
  alpha
  =((n+1)!)/((b-a)^(n+1))
  (f(b)-sum_(k=0)^n f^(k)(a)/k! (b-a)^k).
  $

  Alors les hypothèses du théorème de Rolle sont réunies : il existe $c in ]a,b[$ avec $F_alpha'(c)=0$.

  Calculons la dérivée de la somme. La règle du produit donne une *annulation télescopique* de tous les termes intermédiaires :

  $
  dif/(dif t) (sum_(k=0)^n f^(k)(t)/k! (b-t)^k)
  = f^(n+1)(t)/n! (b-t)^n.
  $

  Ainsi

  $
  F_alpha'(t)=(b-t)^n/n! (alpha-f^(n+1)(t)).
  $

  Par conséquent,

  $
  0=F_alpha'(c)=(b-c)^n/n! (alpha-f^(n+1)(c)).
  $

  Comme $c<b$, le facteur $(b-c)^n/n!$ est non nul, donc $alpha=f^(n+1)(c)$.

  En remplaçant $alpha$ dans son expression, on retrouve la formule de Taylor–Lagrange.
]

== Inégalité de Taylor–Lagrange

#proposition(title: "Majoration du reste")[
  Sous les hypothèses de Taylor–Lagrange, supposons qu'il existe $M>=0$ tel que

  $
  forall t in ]a,b[,quad abs(f^(n+1)(t))<=M.
  $

  Alors

  $
  abs(f(b)-sum_(k=0)^n f^(k)(a)/k! (b-a)^k)
  <= M/(n+1)! (b-a)^(n+1).
  $
]

#proof[
  Taylor–Lagrange fournit un point $c in ]a,b[$ tel que la différence à gauche soit le reste $f^(n+1)(c)(b-a)^(n+1)/(n+1)!$. On en prend la valeur absolue et on utilise $abs(f^(n+1)(c))<=M$.
]

#remark[
  Au rang $n=0$, Taylor–Lagrange se réduit au *théorème des accroissements finis*.
]

= Applications à l'exponentielle

== Inégalité $e^x>=1+x$

Soit $x>=0$. Appliquons Taylor–Lagrange à $f(t)=e^t$ entre $0$ et $x$, à l'ordre $1$.

Il existe $c in ]0,x[$ tel que

$
e^x=1+x+(e^c)/2 x^2.
$

Comme $e^c>0$ et $x^2>=0$,

$
forall x>=0,quad e^x>=1+x.
$

#remark[
  L'inégalité $e^x>=1+x$ est en fait vraie pour *tout* réel $x$. Elle résulte par exemple de la convexité de l'exponentielle ou de Taylor–Lagrange sur le segment joignant $0$ à $x$, dont le reste quadratique est positif.
]

== Développement en série de l'exponentielle

Pour $x in RR$ et $n in NN$, Taylor–Lagrange entre $0$ et $x$ donne

$
e^x=sum_(k=0)^n x^k/k!
+e^(c_n) x^(n+1)/(n+1)!,
$

où $c_n$ est compris entre $0$ et $x$.

Comme $c_n$ appartient au segment joignant $0$ et $x$,

$
0<e^(c_n)<=max(1,e^x).
$

D'où la majoration

$
abs(e^x-sum_(k=0)^n x^k/k!)
<= max(1,e^x) abs(x)^(n+1)/(n+1)!.
$

Pour $x$ fixé, le membre de droite tend vers $0$ lorsque $n->+oo$, car la factorielle croît plus vite que toute puissance.

On obtient donc, pour tout réel $x$,

$
e^x=sum_(k=0)^oo x^k/k!.
$

En particulier,

$
e=e^1=sum_(k=0)^oo 1/k!.
$

#remark[
  *Source et ajout.* Les photographies écrivent le développement en série de $e^x$ et celui de $e$ ; la majoration explicite du reste par $max(1,e^x)abs(x)^(n+1)/(n+1)!$ est une justification ajoutée pour rendre le passage à la limite rigoureux.
]

#remark[
  *Correspondance avec les TD.* Les exemples sur les raccords de dérivabilité, les fonctions oscillantes et la fonction plate $e^(-1/x^2)$ sont traités dans les corrections de TD04. Le CM contient ici les définitions et théorèmes qui les justifient, sans recopier les exercices corrigés.
]
