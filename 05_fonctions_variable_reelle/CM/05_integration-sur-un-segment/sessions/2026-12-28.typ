#import "../../style.typ": *

// source-confidence: high
// source-note: archive WhatsApp Unknown 2026-12-28 at 11.56.43 AM.zip, 26 photos dans l'ordre de livraison ; le début (photo 01 et haut de 02) termine Taylor–Lagrange et est déjà couvert par le chapitre 04.
// source-note: le manuscrit appelle ce chapitre « Chapitre 4 — Intégration sur un segment ». Le dépôt le classe en chapitre 05 pour conserver les chapitres existants.
// source-uncertainty: 28/12/2026 est la date d'envoi et de classement, pas une date de séance vérifiée ; plusieurs séances semblent regroupées.
// source-verification: des hypothèses et justifications sont précisées ; le cas général de l'intégrabilité des fonctions continues par morceaux reste explicitement admis dans les notes.
// source-note: les croquis d'aires, d'encadrements et de subdivisions sont expliqués algébriquement plutôt que reproduits photographiquement ; les passages barrés ne sont pas retenus.

#align(center)[
  #text(size: 18pt, weight: "bold")[CM — Intégration sur un segment]
  #v(0.2em)
  #text(size: 10pt)[Date de classement : 28/12/2026 (séances non datées)]
]
#line(length: 100%)
#v(0.7em)

= I. Construction de l'intégrale

== 1. Exemple introductif

// Photos 02–03.
Considérons $f:x mapsto e^x$ sur $[0,1]$. On cherche à définir un nombre qui mesure l'aire comprise entre sa courbe, l'axe des abscisses et les droites $x=0$ et $x=1$ : l'intégrale $integral_0^1 e^x dif x$.

Pour $n in NN^*$, découpons $[0,1]$ en $n$ intervalles de longueur $1/n$, avec $x_j=j/n$. La croissance de l'exponentielle permet d'encadrer l'aire par les rectangles inférieurs et supérieurs. La somme des aires inférieures est

$
A_1(n)=1/n sum_(j=0)^(n-1) e^(j/n)
=1/n (1-(e^(1/n))^n)/(1-e^(1/n))
=(e-1) (1/n)/(e^(1/n)-1).
$

Comme $lim_(u->0) (e^u-1)/u=1$, on obtient $A_1(n)->e-1$.

La somme supérieure vaut

$
A_2(n)=1/n sum_(j=1)^n e^(j/n)=e^(1/n) A_1(n),
$

et tend également vers $e-1$. Les deux sommes ont même limite, ce qui conduit à $integral_0^1 e^x dif x=e-1$.

== 2. Intégrale d'une fonction en escalier

// Photos 03–07.
#definition(title: "Subdivision")[
  Soient $a<b$. Une subdivision de $[a,b]$ est une suite finie strictement croissante $(x_j)_(0<=j<=n)$ telle que $a=x_0<x_1<...<x_n=b$ ($n in NN^*$).

  La subdivision régulière (uniforme) en $n$ sous-intervalles est donnée par $x_j=a+j (b-a)/n$, pour $j in {0,...,n}$. Tous ses intervalles ont pour longueur $(b-a)/n$.
]

#definition(title: "Fonction en escalier")[
  Une fonction $f:[a,b]->RR$ est en escalier s'il existe une subdivision $(x_j)_(0<=j<=n)$ de $[a,b]$ et des réels $c_1,...,c_n$ tels que

  $
  forall j in {1,...,n}, quad forall x in ]x_(j-1),x_j[, quad f(x)=c_j.
  $

  On dit que la subdivision est adaptée à $f$.
]

#remark[
  L'ajout d'un nombre fini de points à une subdivision adaptée laisse celle-ci adaptée. Les valeurs aux points de subdivision sont arbitraires. Une fonction en escalier ne prend qu'un nombre fini de valeurs et est donc bornée.
]

#definition(title: "Intégrale d'une fonction en escalier")[
  Pour une subdivision adaptée et des valeurs $c_j$ comme ci-dessus, on définit

  $
  integral_a^b f(x) dif x=sum_(j=1)^n c_j (x_j-x_(j-1)).
  $
]

Si $c_j>0$, le terme est l'aire du rectangle correspondant ; si $c_j<0$, l'aire est comptée négativement. On parle d'aire algébrique. Si $f$ est constante, égale à $m$ sauf en un nombre fini de points, alors $integral_a^b f(x) dif x=m(b-a)$. C'est notamment $0$ si $f$ est nulle sauf en ces points.

#proof[
  Montrons que cette définition est indépendante de la subdivision adaptée.

  1. Ajoutons un point $y in ]x_(j-1),x_j[$. Le terme $c_j(x_j-x_(j-1))$ est remplacé par

     $
     c_j(y-x_(j-1))+c_j(x_j-y)=c_j(x_j-x_(j-1)).
     $

     Les autres termes ne changent pas.
  2. Par répétition, un nombre fini d'ajouts ne modifie pas la somme.
  3. Soient $X$ et $Y$ deux subdivisions adaptées. Leur union ordonnée $Z=X union Y$ est une subdivision adaptée qui raffine $X$ et $Y$. D'après l'étape 2, les valeurs calculées avec $X$ et $Z$, puis avec $Y$ et $Z$, sont identiques.
]

#proposition(title: "Propriétés de l'intégrale des fonctions en escalier")[
  Soient $f,g$ en escalier sur $[a,b]$ et $lambda in RR$.

  - Linéarité : $lambda f+g$ est en escalier, et
    $ integral_a^b (lambda f+g)(x) dif x=lambda integral_a^b f(x) dif x+integral_a^b g(x) dif x. $
  - Croissance : si $f(x)>=g(x)$ hors des points d'une subdivision adaptée commune, alors $integral_a^b f>=integral_a^b g$.
  - Chasles : pour tout $c in [a,b]$,
    $ integral_a^b f(x) dif x=integral_a^c f(x) dif x+integral_c^b f(x) dif x. $
]

#proof[
  Choisissons une subdivision adaptée simultanément à $f$ et $g$, en prenant l'union de leurs subdivisions. Sur chaque intervalle ouvert, notons $c_j$ et $d_j$ leurs valeurs. La somme de $(lambda c_j+d_j)(x_j-x_(j-1))$ se sépare en deux sommes, ce qui donne la linéarité. Si $c_j>=d_j$, chaque terme de la somme pour $f$ est supérieur ou égal à celui pour $g$, d'où la croissance.

  Pour Chasles, ajoutons $c$ à la subdivision si nécessaire. Si $c=x_k$, la somme totale se sépare en les termes d'indices $1$ à $k$, puis $k+1$ à $n$ ; ce sont les deux intégrales annoncées.
]

== 3. Fonctions intégrables au sens de Riemann

// Photos 07–09.
#definition(title: "Intégrabilité (Riemann)")[
  Une fonction $f:[a,b]->RR$ est intégrable au sens de Riemann si, pour tout $epsilon>0$, il existe deux fonctions en escalier $L_epsilon,U_epsilon$ sur $[a,b]$ telles que

  $
  L_epsilon<=f<=U_epsilon, quad
  0<=integral_a^b (U_epsilon-L_epsilon)(x) dif x<epsilon.
  $
]

Toute fonction intégrable est bornée, puisqu'elle est encadrée par deux fonctions en escalier bornées.

#proposition(title: "Définition de l'intégrale")[
  Pour $f$ intégrable sur $[a,b]$, considérons
  $
  A^+(f)={integral_a^b U(x) dif x | U "en escalier et" f<=U},
  $
  $
  A^-(f)={integral_a^b L(x) dif x | L "en escalier et" L<=f}.
  $

  $A^+(f)$ admet une borne inférieure et $A^-(f)$ une borne supérieure, avec

  $
  inf A^+(f)=sup A^-(f).
  $

  Cette valeur commune définit $integral_a^b f(x) dif x$.
]

#proof[
  Par intégrabilité, il existe au moins un encadrement $L_1<=f<=U_1$. Les ensembles $A^+(f)$ et $A^-(f)$ sont donc non vides. Toute fonction en escalier $L<=f$ vérifie $L<=U_1$, et toute fonction en escalier $U>=f$ vérifie $U>=L_1$. Par croissance, $integral_a^b U_1$ majore $A^-(f)$ et $integral_a^b L_1$ minore $A^+(f)$.

  Pour tous $L<=f<=U$, on a $integral_a^b L<=integral_a^b U$. Par passage aux bornes, $sup A^-(f)<=inf A^+(f)$.

  Pour $epsilon>0$, choisissons $L_epsilon,U_epsilon$ comme dans la définition. Alors

  $
  integral_a^b L_epsilon<=sup A^-(f)<=inf A^+(f)<=integral_a^b U_epsilon,
  $

  donc $0<=inf A^+(f)-sup A^-(f)<epsilon$. Ceci étant vrai pour tout $epsilon>0$, la différence est nulle.
]

#remark[
  Toute fonction en escalier est intégrable (prendre $L_epsilon=U_epsilon=f$) et les deux définitions de son intégrale coïncident. Si $L,U$ sont en escalier et $L<=f<=U$, alors $integral_a^b L<=integral_a^b f<=integral_a^b U$.
]

// Photos 09–10.
#proposition(title: "Critère par encadrements intégrables")[
  Une fonction $f:[a,b]->RR$ est intégrable si et seulement s'il existe deux suites de fonctions intégrables $(g_n)$ et $(h_n)$ telles que $g_n<=f<=h_n$ et

  $
  lim_(n->+oo) integral_a^b (h_n-g_n)(x) dif x=0.
  $
]

#proof[
  Si $f$ est intégrable, pour tout $n>=1$ prenons deux fonctions en escalier $L_n<=f<=U_n$ dont l'écart des intégrales est inférieur à $1/n$. On pose $g_n=L_n,h_n=U_n$.

  Réciproquement, supposons que les suites existent. Pour $epsilon>0$, choisissons $n$ tel que $integral_a^b (h_n-g_n)<epsilon/3$. Les fonctions $g_n,h_n$ étant intégrables, il existe des encadrements en escalier $L_epsilon<=h_n<=U_epsilon$ et $tilde(L)_epsilon<=g_n<=tilde(U)_epsilon$, dont les écarts respectifs des intégrales sont inférieurs à $epsilon/3$.

  On a $tilde(L)_epsilon<=f<=U_epsilon$. Par le principe d'encadrement, $integral_a^b (U_epsilon-h_n)<epsilon/3$ et $integral_a^b(g_n-tilde(L)_epsilon)<epsilon/3$. En additionnant ces deux inégalités à celle qui définit $n$, on trouve $integral_a^b (U_epsilon-tilde(L)_epsilon)<epsilon$.
]

// Photos 10–11.
#proposition(title: "Propriétés de l'intégrale de Riemann")[
  Soient $f,g:[a,b]->RR$ intégrables.
  - Linéarité : $lambda f+g$ est intégrable et
    $ integral_a^b (lambda f+g)=lambda integral_a^b f+integral_a^b g. $
  - Croissance : si $f>=g$, alors $integral_a^b f>=integral_a^b g$.
  - Si $f$ et $g$ ne diffèrent qu'en un nombre fini de points, elles ont la même intégrale.
  - Relation de Chasles : pour $c in [a,b]$, les restrictions sont intégrables et $integral_a^b f=integral_a^c f+integral_c^b f$.
  - $abs(f)$ est intégrable et $abs(integral_a^b f)<=integral_a^b abs(f)$.
]

#proof[
  Linéarité et Chasles se déduisent des propriétés des fonctions en escalier et de la définition par encadrement. Si $f>=0$, alors la fonction en escalier nulle est une minorante ; ainsi $integral_a^b f>=0$. Appliquons cela à $f-g$ pour la croissance.

  Si $f,g$ ne diffèrent qu'en un nombre fini de points, $f-g$ est en escalier et nulle ailleurs ; son intégrale est nulle.

  On a $-abs(f)<=f<=abs(f)$, donc $-integral_a^b abs(f)<=integral_a^b f<=integral_a^b abs(f)$. Pour justifier au préalable l'intégrabilité de $abs(f)$, si $L<=f<=U$, les fonctions en escalier $max(0,L,-U)$ et $max(abs(L),abs(U))$ encadrent $abs(f)$ et leur différence est majorée par $U-L$ (précision ajoutée).
]

== 4. Fonctions continues par morceaux

// Photos 11–13.
#definition[
  Une fonction $f:[a,b]->RR$ est continue par morceaux s'il existe une subdivision $(x_j)_(0<=j<=n)$ telle que, pour tout $j in {1,...,n}$,
  - $f$ est continue sur $]x_(j-1),x_j[$ ;
  - $f$ admet une limite finie à droite en $x_(j-1)$ ;
  - $f$ admet une limite finie à gauche en $x_j$.
]

#proposition(title: "Intégrabilité des fonctions continues par morceaux")[
  Toute fonction continue par morceaux sur un segment est intégrable. Le cours admet partiellement ce résultat et démontre le cas où $f$ est de classe $C^1$ sur $[a,b]$.
]

#proof[
  Supposons $f$ de classe $C^1$. La fonction $f'$ est continue sur le compact $[a,b]$, donc bornée. Soit $K>=0$ tel que $abs(f')<=K$. Par l'inégalité des accroissements finis, pour tous $x,y in [a,b]$, $abs(f(x)-f(y))<=K abs(x-y)$.

  Pour $epsilon>0$, prenons $n in NN^*$ tel que $K(b-a)^2/n<epsilon$. Posons $x_j=a+j(b-a)/n$. Sur chaque $[x_(j-1),x_j]$, $f$ atteint ses bornes
  $
  m_j=min_(x in [x_(j-1),x_j]) f(x), quad M_j=max_(x in [x_(j-1),x_j]) f(x).
  $

  Définissons les fonctions en escalier $L_epsilon$ et $U_epsilon$ égales à $m_j$ et $M_j$ à l'intérieur du sous-intervalle, et à $f(x_j)$ aux points de subdivision. On a $L_epsilon<=f<=U_epsilon$.

  En deux points $c_j,d_j$ du sous-intervalle, $f$ atteint respectivement $M_j,m_j$. D'où

  $
  0<=M_j-m_j<=K abs(c_j-d_j)<=K (b-a)/n.
  $

  Il vient
  $
  integral_a^b (U_epsilon-L_epsilon)
  =sum_(j=1)^n (M_j-m_j)(b-a)/n
  <=K (b-a)^2/n<epsilon.
  $
  Ceci prouve l'intégrabilité dans le cas $C^1$.
]

== 5. Sommes de Riemann

// Photos 13–14.
#definition(title: "Somme de Riemann")[
  Soit $f:[a,b]->RR$ continue. Pour $n>=1$, choisissons la subdivision régulière $x_j=a+j(b-a)/n$, et pour chaque $j$ un point $eta_j in [x_(j-1),x_j]$.

  La somme de Riemann associée vaut
  $
  S_n(f,(eta_j)_(1<=j<=n))
  =sum_(j=1)^n f(eta_j)(x_j-x_(j-1))
  =(b-a)/n sum_(j=1)^n f(eta_j).
  $

  Le choix des extrémités droites donne $(b-a)/n sum_(j=1)^n f(a+j(b-a)/n)$ ; celui des extrémités gauches donne $(b-a)/n sum_(j=0)^(n-1) f(a+j(b-a)/n)$.
]

#theorem(title: "Théorème des sommes de Riemann")[
  Si $f$ est continue sur $[a,b]$, les sommes régulières avec extrémités droites ou gauches tendent vers $integral_a^b f(x) dif x$ lorsque $n->+oo$ :
  $
  lim_(n->+oo) (b-a)/n sum_(j=1)^n f(a+j(b-a)/n)
  =integral_a^b f(x) dif x,
  $
  $
  lim_(n->+oo) (b-a)/n sum_(j=0)^(n-1) f(a+j(b-a)/n)
  =integral_a^b f(x) dif x.
  $
]

#example[
  Étudions $u_n=sum_(i=1)^n 1/(n+i)$. Pour $n>=1$,
  $
  u_n=1/n sum_(i=1)^n 1/(1+i/n).
  $
  On reconnaît une somme de Riemann sur $[0,1]$ pour la fonction continue $f(x)=1/(1+x)$. Donc
  $
  lim_(n->+oo)u_n=integral_0^1 1/(1+x) dif x=ln(2).
  $
]
Pour reconnaître une somme de Riemann, chercher le facteur $1/n$, une somme de $1$ à $n$ (ou de $0$ à $n-1$) et un argument dépendant de $i/n$.

= II. Primitives et intégrale d'une fonction continue

// Photos 14–17.
Par convention, $integral_a^a f=0$ et $integral_b^a f=-integral_a^b f$.

#definition(title: "Primitive")[
  Soit $I$ un intervalle et $f:I->RR$ continue. Une fonction $F:I->RR$ est une primitive de $f$ si elle est dérivable sur $I$ et $F'(x)=f(x)$ pour tout $x in I$.
]

#proposition[
  Deux primitives $F,G$ d'une même fonction sur un intervalle $I$ diffèrent d'une constante : $exists C in RR, forall x in I, F(x)=G(x)+C$.
]

#proof[
  $(F-G)'=F'-G'=f-f=0$. Par le théorème des accroissements finis, pour $x,y in I$, $(F-G)(x)-(F-G)(y)=(F-G)'(c)(x-y)=0$. Ainsi $F-G$ est constante.
]

#warning[
  Il est essentiel que $I$ soit un intervalle. Sur $RR^*$, posons $f(x)=x/abs(x)$, $F(x)=abs(x)$ et
  $
  G(x)=cases(x & "si" x>0, -x+1 & "si" x<0).
  $
  Les deux fonctions sont des primitives de $f$, mais $F-G$ vaut $0$ sur $]0,+oo[$ et $-1$ sur $]-oo,0[$ : la différence n'est pas constante sur $RR^*$.
]

#theorem(title: "Théorème fondamental de l'analyse")[
  Soit $I$ un intervalle, $f:I->RR$ continue et $a in I$. La fonction
  $
  F(x)=integral_a^x f(t) dif t
  $
  est l'unique primitive de $f$ sur $I$ qui s'annule en $a$.
]

#proof[
  Le segment joignant $a$ à $x$ est contenu dans $I$, donc $F$ est bien définie. De plus $F(a)=0$. L'unicité découle du résultat précédent : deux primitives nulles en $a$ diffèrent de la constante $0$.

  Soit $x_0 in I$ et $x!=x_0$. Par Chasles,
  $
  (F(x)-F(x_0))/(x-x_0)-f(x_0)
  =1/(x-x_0) integral_(x_0)^x (f(t)-f(x_0)) dif t.
  $
  Pour $epsilon>0$, la continuité de $f$ en $x_0$ fournit $eta>0$ tel que $abs(t-x_0)<eta$ entraîne $abs(f(t)-f(x_0))<epsilon$ pour $t in I$.

  Si $abs(x-x_0)<eta$, cette estimation vaut sur tout le segment joignant $x_0$ à $x$. L'inégalité triangulaire pour l'intégrale (orientée si nécessaire) donne
  $
  abs((F(x)-F(x_0))/(x-x_0)-f(x_0))
  <=1/abs(x-x_0) epsilon abs(x-x_0)=epsilon.
  $
  D'où $F'(x_0)=f(x_0)$.
]

#proposition(title: "Calcul de l'intégrale par une primitive")[
  Si $F$ est une primitive de $f$ continue sur un intervalle $I$, alors pour $a,b in I$,
  $
  integral_a^b f(t) dif t=F(b)-F(a).
  $
]

#proof[
  Le théorème fondamental montre que $x mapsto integral_a^x f(t) dif t$ est une primitive. Il existe donc $C in RR$ tel que $F(x)=integral_a^x f+C$. En $x=a$, $C=F(a)$ ; en $x=b$, on obtient la formule.
]

#proposition(title: "Non-dégénérescence")[
  Soient $a<b$ et $f:[a,b]->RR$ continue et positive (au sens large). Alors
  $
  integral_a^b f(t) dif t=0 <=> forall t in [a,b], f(t)=0.
  $
]

#proof[
  Le sens réciproque est immédiat. Si l'intégrale est nulle, la primitive $F(x)=integral_a^x f(t) dif t$ vérifie $F(a)=F(b)=0$ et $F'=f>=0$. Donc $F$ est croissante. Pour tout $x in [a,b]$, $0=F(a)<=F(x)<=F(b)=0$. Ainsi $F=0$, puis $f=F'=0$.
]

== Inégalité de Cauchy–Schwarz

// Photos 18–19.
#proposition[
  Soient $f,g:[a,b]->RR$ continues avec $a<b$. Alors
  $
  abs(integral_a^b f(t)g(t) dif t)
  <=sqrt(integral_a^b f(t)^2 dif t) sqrt(integral_a^b g(t)^2 dif t).
  $
  Il y a égalité si et seulement si les fonctions sont linéairement dépendantes : l'une est un multiple réel de l'autre.
]

#proof[
  Si $g=0$, l'inégalité est immédiate. Sinon, par non-dégénérescence, $A=integral_a^b g^2>0$. Pour tout $lambda in RR$,
  $
  0<=integral_a^b (f+lambda g)^2=A lambda^2+2B lambda+C,
  $
  où $B=integral_a^b f g$ et $C=integral_a^b f^2$. Ce polynôme du second degré, positif au sens large sur $RR$, possède un discriminant non positif : $4B^2-4 A C<=0$. Donc $abs(B)<=sqrt(A C)$.

  Si $f$ et $g$ sont proportionnelles, on a directement égalité. Réciproquement, si $g!=0$ et le discriminant est nul, la racine double est $lambda_0=-B/A$. On a $integral_a^b(f+lambda_0g)^2=0$. La non-dégénérescence implique $f+lambda_0g=0$ sur $[a,b]$. Le cas $g=0$ donne également la dépendance linéaire.
]

#example[
  Pour $g=1$, on trouve
  $
  (integral_a^b f(t) dif t)^2<=(b-a) integral_a^b f(t)^2 dif t,
  $
  avec égalité si et seulement si $f$ est constante.
]

== Formule de Taylor avec reste intégral

// Photo 19.
#theorem[
  Si $f:[a,b]->RR$ est de classe $C^(n+1)$, alors
  $
  f(b)=sum_(k=0)^n f^(k)(a)/k! (b-a)^k+integral_a^b (b-t)^n/n! f^(n+1)(t) dif t.
  $
]

#proof[
  Pour $p=0$, le théorème fondamental donne $f(b)=f(a)+integral_a^b f'(t) dif t$.

  Supposons la formule vraie à l'ordre $p<n$. Intégrons par parties le reste à cet ordre, en choisissant la primitive $-(b-t)^(p+1)/(p+1)!$ de $(b-t)^p/p!$ :
  $
  integral_a^b (b-t)^p/p! f^(p+1)(t) dif t
  = f^(p+1)(a)/(p+1)! (b-a)^(p+1)
  + integral_a^b (b-t)^(p+1)/(p+1)! f^(p+2)(t) dif t.
  $
  On obtient la formule à l'ordre $p+1$. La récurrence s'achève à l'ordre $n$. (Le dernier remplacement complète le calcul visible dans les notes.)
]

= III. Techniques d'intégration

== 1. Primitives usuelles

// Photo 20.
#table(
  columns: (1.3fr, 1fr, 1.2fr),
  inset: 5pt,
  table.header([Domaine], [$f(x)$], [Une primitive $F(x)$]),
  [Sur un intervalle où $x^alpha$ est défini, $alpha!=-1$], [$x^alpha$], [$x^(alpha+1)/(alpha+1)$],
  [$RR^*$ (par composante)], [$1/x$], [$ln abs(x)$],
  [$RR$], [$e^x$], [$e^x$],
  [$]0,+oo[$], [$ln(x)$], [$x ln(x)-x$],
  [$RR$], [$cos(x)$], [$sin(x)$],
  [$RR$], [$sin(x)$], [$-cos(x)$],
  [$]-pi/2,pi/2[$], [$1/cos^2(x)=1+tan^2(x)$], [$tan(x)$],
  [$RR$], [$1/(1+x^2)$], [$arctan(x)$],
  [$]-1,1[$], [$1/sqrt(1-x^2)$], [$arcsin(x)$],
)

Pour les puissances : $RR$ convient lorsque $alpha in NN$ ; $RR^*$ pour les entiers négatifs, hors $alpha=-1$ ; $]0,+oo[$ convient pour les autres puissances réelles. Toute primitive sur un intervalle diffère de la primitive affichée par une constante.

== 2. Reconnaissance d'une dérivée composée

// Photos 20–21.
#proposition[
  Soient $u:J->I$ de classe $C^1$, $g:I->RR$ continue et $G$ une primitive de $g$ sur l'intervalle $I$. Alors $x mapsto G(u(x))$ est une primitive de $f(x)=u'(x)g(u(x))$ sur $J$.
]

#proof[Il suffit de dériver la composée : $(G compose u)'=(G' compose u)u'$.]

#example[
  Sur $]-pi/2,pi/2[$, $tan(x)=sin(x)/cos(x)=-u'(x)/u(x)$ avec $u(x)=cos(x)>0$. Une primitive est donc $-ln(cos(x))$.

  Soit $a in RR^*$. On écrit
  $
  1/(x^2+a^2)=1/a^2 dot 1/(1+(x/a)^2)
  =1/a dot (1/a)/(1+(x/a)^2).
  $
  Avec $u(x)=x/a$, une primitive sur $RR$ est $1/a arctan(x/a)$.
]

== 3. Intégration par parties

// Photos 21–22.
#proposition[
  Soient $u,v$ de classe $C^1$ sur un intervalle $I$. Si $H$ est une primitive de $u v'$, alors $u v-H$ est une primitive de $u' v$. En particulier,
  $
  integral_a^b u'(x)v(x) dif x
  =u(b)v(b)-u(a)v(a)-integral_a^b u(x)v'(x) dif x.
  $
]

#proof[On réarrange l'identité $(u v)'=u' v+u v'$ et on applique le théorème fondamental.]

#example[
  Une primitive de $arcsin(x)$ sur $]-1,1[$ s'obtient avec $u(x)=x$ et $v(x)=arcsin(x)$. Comme
  $
  u(x)v'(x)=x/sqrt(1-x^2)=- (sqrt(1-x^2))',
  $
  la primitive cherchée est $x arcsin(x)+sqrt(1-x^2)$.
]

#example[
  Cherchons une primitive de $f(x)=cos(x)e^(2x)$ sur $RR$. En dérivant le premier produit puis le second, on obtient
  $
  f(x)=(sin(x)e^(2x))'-2sin(x)e^(2x),
  $
  $
  -2sin(x)e^(2x)=(2cos(x)e^(2x))'-4cos(x)e^(2x).
  $
  Ainsi $5f=(sin(x)e^(2x)+2cos(x)e^(2x))'$, d'où la primitive
  $
  (sin(x)+2cos(x))e^(2x)/5.
  $
]

== 4. Changement de variables

// Photos 22–24.
#proposition(title: "Formule du changement de variable")[
  Soient $I,J$ des intervalles, $phi:J->I$ de classe $C^1$ et $f:I->RR$ continue. Pour $a,b in J$,
  $
  integral_(phi(a))^(phi(b)) f(x) dif x
  =integral_a^b f(phi(t)) phi'(t) dif t.
  $
]

#proof[
  Si $F$ est une primitive de $f$, le membre de gauche vaut $F(phi(b))-F(phi(a))$. Le membre de droite est l'intégrale de la dérivée de $F compose phi$ ; il vaut donc le même nombre.
]

Dans le calcul d'une intégrale sur $[alpha,beta]$, poser $x=phi(t)$, chercher $a,b$ tels que $phi(a)=alpha$ et $phi(b)=beta$, remplacer $x$ par $phi(t)$ et $dif x$ par $phi'(t) dif t$. Ne pas oublier les nouvelles bornes.

#example(title: "Aire du disque unité")[
  Le cercle de centre $(0,0)$ et de rayon $1$ a pour équation $x^2+y^2=1$. Son quart supérieur droit a pour aire $integral_0^1 sqrt(1-x^2) dif x$. Donc l'aire du disque est
  $
  A=4 integral_0^1 sqrt(1-x^2) dif x.
  $
  Posons $x=sin(t)$, $0<=t<=pi/2$. Alors $dif x=cos(t) dif t$, et $sqrt(1-sin^2(t))=abs(cos(t))=cos(t)$. Comme $cos^2(t)=(1+cos(2t))/2$, on trouve
  $
  A=4 integral_0^(pi/2) cos^2(t) dif t
  =lr([2t+sin(2t)]_0^(pi/2))=pi.
  $
]

#example[
  Soit $a>0$, et
  $
  I=integral_(1/a)^a x ln(x)/(1+x^2)^2 dif x.
  $
  Posons $x=1/t$ ; alors $dif x=-1/t^2 dif t$, et les bornes deviennent $a$ et $1/a$. Par simplification,
  $
  I=integral_a^(1/a) t ln(t)/(1+t^2)^2 dif t=-I.
  $
  Par conséquent $I=0$.
]

== 5. Fractions rationnelles

// Photos 24–26.
#theorem(title: "Décomposition en éléments simples (admise)")[
  Soient $P,Q in RR[X]$, $Q$ non constant. Écrivons la décomposition de $Q$ en facteurs irréductibles unitaires sur $RR$ :
  $
  Q(X)=lambda product_(i=1)^r (X-b_i)^(k_i)
  product_(j=1)^s (X^2+p_j X+q_j)^(ell_j),
  $
  où $r,s in NN$ avec $(r,s)!=(0,0)$, les facteurs sont distincts, $lambda!=0$, tous les exposants sont des entiers strictement positifs, et $p_j^2-4q_j<0$.

  Alors $P/Q$ est la somme :
  - du polynôme $E$, quotient de la division euclidienne $P=E Q+R$, avec $deg(R)<deg(Q)$ (ou $R=0$) ;
  - d'éléments simples de première espèce $a_(i,n)/(X-b_i)^n$ avec $1<=n<=k_i$ ;
  - d'éléments simples de seconde espèce $(c_(j,m)X+d_(j,m))/(X^2+p_j X+q_j)^m$ avec $1<=m<=ell_j$.

  Le calcul de primitives de $P/Q$ se ramène donc aux primitives de ces éléments.
]

*Première espèce.* Pour un intervalle ne contenant pas $b$ :

$
integral a/(x-b) dif x=a ln abs(x-b)+K;
$

$
integral a/(x-b)^n dif x=a/(1-n) (x-b)^(1-n)+K quad (n>=2).
$

*Seconde espèce, $m=1$.* Posons $D(x)=x^2+p x+q$ avec $p^2-4q<0$. Comme

$
(c x+d)/D(x)=c/2 (2x+p)/D(x)+(d-c p/2)/D(x),
$

et $D(x)=(x+p/2)^2+delta^2$, où $delta=sqrt(q-p^2/4)>0$, une primitive est

$
c/2 ln(D(x))+(d-c p/2)/delta arctan((x+p/2)/delta).
$

*Seconde espèce, $m>=2$.* Écrivons

$
(c x+d)/(D(x)^m)=c/2 (2x+p)/(D(x)^m)+(d-c p/2)/(D(x)^m).
$

Le premier terme est du type $u'/u^m$ et admet la primitive $c/(2(1-m)) D(x)^(1-m)$. Pour le second, poser $y=(x+p/2)/delta$ ramène à une constante fois $1/(1+y^2)^m$ ; on peut calculer ses primitives par récurrence.

#example[
  Calculons une primitive de $1/(1+y^2)^2$. Comme
  $
  1/(1+y^2)^2=1/(1+y^2)-y^2/(1+y^2)^2,
  $
  et, par dérivation ou intégration par parties,
  $
  -y^2/(1+y^2)^2=(y/(2(1+y^2)))'-1/(2(1+y^2)),
  $
  une primitive est $1/2 arctan(y)+y/(2(1+y^2))$.
]

#example[
  Calculons une primitive de $(5x-3)/(x^2-6x+11)$. Le discriminant vaut $36-44=-8<0$. On a
  $
  (5x-3)/(x^2-6x+11)
  =5/2 (2x-6)/(x^2-6x+11)+12/((x-3)^2+2).
  $
  Une primitive est donc
  $
  5/2 ln(x^2-6x+11)+6sqrt(2) arctan((x-3)/sqrt(2)).
  $
]
