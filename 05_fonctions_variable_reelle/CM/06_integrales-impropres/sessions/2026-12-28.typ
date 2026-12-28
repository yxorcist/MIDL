#import "../../style.typ": *

// source-confidence: high
// source-note: archive WhatsApp Unknown 2026-12-28 at 11.56.49 AM.zip, 10 photos ordonnées.
// source-note: chapitre 5 dans le manuscrit, chapitre 06 dans la numérotation du dépôt.
// source-uncertainty: 28/12/2026 est la date d'envoi et de classement, pas une date de séance vérifiée.
// source-verification: le théorème de comparaison est précisé lorsque la domination ne vaut qu'au voisinage de la borne impropre ; la comparaison des valeurs de l'intégrale sur tout l'intervalle exige la domination sur tout l'intervalle.

#align(center)[
  #text(size: 18pt, weight: "bold")[CM — Intégrales impropres]
  #v(0.2em)
  #text(size: 10pt)[Date de classement : 28/12/2026 (séances non datées)]
]
#line(length: 100%)
#v(0.7em)

= I. Terminologie et exemples

// Photos 01–02.
On cherche à étendre l'intégrale à une fonction continue sur $]a,b]$, $[a,b[$ ou $]a,b[$, éventuellement avec $a=-oo$ ou $b=+oo$.

#definition(title: "Intégrale impropre à droite")[
  Soient $a in RR$, $b in RR union {+oo}$ avec $a<b$, et $f:[a,b[->RR$ continue. L'intégrale $integral_a^b f(t) dif t$ est convergente si la fonction $x mapsto integral_a^x f(t) dif t$ admet une limite finie lorsque $x->b$. Dans ce cas, on pose

  $
  integral_a^b f(t) dif t=lim_(x->b^-) integral_a^x f(t) dif t.
  $

  Si cette limite finie n'existe pas, l'intégrale est divergente. Lorsque $b=+oo$, la limite est comprise en $+oo$.
]

#definition(title: "Intégrale impropre à gauche")[
  Soient $b in RR$, $a in RR union {-oo}$ avec $a<b$, et $f:]a,b]->RR$ continue. L'intégrale $integral_a^b f(t) dif t$ est convergente si la fonction $x mapsto integral_x^b f(t) dif t$ admet une limite finie lorsque $x->a$. Dans ce cas,

  $
  integral_a^b f(t) dif t=lim_(x->a^+) integral_x^b f(t) dif t.
  $

  Dans le cas contraire, l'intégrale est divergente.
]

#example[
  La fonction $t mapsto e^(-t)$ est continue sur $[0,+oo[$. Pour tout $x>0$,

  $
  integral_0^x e^(-t) dif t=lr([-e^(-t)]_0^x)=1-e^(-x) -> 1
  quad (x->+oo).
  $

  Ainsi $integral_0^(+oo) e^(-t) dif t$ converge et vaut $1$.
]

#example[
  La fonction $t mapsto 1/sqrt(1-t)$ est continue sur $[0,1[$. Pour $0<x<1$,

  $
  integral_0^x (dif t)/sqrt(1-t)=lr([-2sqrt(1-t)]_0^x)
  =2-2sqrt(1-x) -> 2 quad (x->1^-).
  $

  Donc $integral_0^1 (dif t)/sqrt(1-t)$ converge et vaut $2$.
]

#example[
  La fonction $t mapsto 1/t$ est continue sur $]0,1]$. Pour $0<x<1$,

  $
  integral_x^1 (dif t)/t=lr([ln(t)]_x^1)=-ln(x)->+oo
  quad (x->0^+).
  $

  Ainsi $integral_0^1 (dif t)/t$ diverge.
]

#remark[
  On ne dispose pas toujours d'une primitive connue permettant de déterminer directement la nature d'une intégrale impropre.

  La nature d'une intégrale impropre ne dépend pas du point initial choisi : si $f:[a,b[->RR$ est continue et $c in [a,b[$, alors $integral_a^b f$ converge si et seulement si $integral_c^b f$ converge. En effet, pour $x>=c$, $integral_a^x f=integral_a^c f+integral_c^x f$. Un résultat analogue vaut pour une intégrale impropre à gauche.
]

#definition(title: "Deux bornes impropres")[
  Soit $f:]a,b[->RR$ continue, éventuellement avec $a=-oo$ et/ou $b=+oo$. Pour étudier $integral_a^b f(t) dif t$, on fixe $c in ]a,b[$ et on étudie séparément $integral_a^c f(t) dif t$ et $integral_c^b f(t) dif t$.

  L'intégrale $integral_a^b f(t) dif t$ converge si et seulement si les deux intégrales convergent ; on a alors

  $
  integral_a^b f(t) dif t
  =integral_a^c f(t) dif t+integral_c^b f(t) dif t.
  $

  La convergence et la valeur obtenue ne dépendent pas du choix de $c$, par Chasles.
]

= II. Intégrales de Riemann

// Photos 02–04.
#theorem[
  Soit $alpha in RR$.
  - $integral_1^(+oo) (dif t)/t^alpha$ converge si et seulement si $alpha>1$ ; dans ce cas elle vaut $1/(alpha-1)$.
  - $integral_0^1 (dif t)/t^alpha$ converge si et seulement si $alpha<1$ ; dans ce cas elle vaut $1/(1-alpha)$.
]

#proof[
  La fonction $t mapsto t^(-alpha)$ est continue sur $]0,+oo[$.

  Pour $x>1$,

  $
  integral_1^x (dif t)/t^alpha
  =cases(ln(x) & "si" alpha=1,
    (x^(1-alpha)-1)/(1-alpha) & "si" alpha!=1).
  $

  Si $alpha=1$, la limite en $+oo$ est $+oo$. Si $alpha>1$, on a $1-alpha<0$, donc $x^(1-alpha)->0$ : la limite est $1/(alpha-1)$. Si $alpha<1$, $x^(1-alpha)->+oo$, et la limite est $+oo$.

  Pour $0<x<1$,

  $
  integral_x^1 (dif t)/t^alpha
  =cases(-ln(x) & "si" alpha=1,
    (1-x^(1-alpha))/(1-alpha) & "si" alpha!=1).
  $

  Si $alpha=1$, la limite en $0^+$ est $+oo$. Si $alpha>1$, $x^(1-alpha)->+oo$ et $1-alpha<0$ : la limite est $+oo$. Si $alpha<1$, $x^(1-alpha)->0$, et la limite est $1/(1-alpha)$.
]

#proposition(title: "Corollaire aux bornes finies")[
  Soient $a,b in RR$ avec $a<b$ et $alpha in RR$. Chacune des intégrales
  $
  integral_a^b (dif t)/(b-t)^alpha
  quad "et" quad integral_a^b (dif t)/(t-a)^alpha
  $
  converge si et seulement si $alpha<1$.
]

#proof[
  Pour $x in ]a,b[$,

  $
  integral_a^x (dif t)/(b-t)^alpha
  =cases(-ln(b-x)+ln(b-a) & "si" alpha=1,
  ((b-a)^(1-alpha)-(b-x)^(1-alpha))/(1-alpha) & "si" alpha!=1).
  $

  Comme précédemment, la limite en $b^-$ est finie si et seulement si $alpha<1$. Le changement de variable $u=a+b-t$ ramène le second cas au premier.
]

#example[
  $integral_0^2 (dif t)/(2-t)^(1/2)$ converge car $alpha=1/2<1$.
]

= III. Théorèmes de convergence

// Photos 04–05.
On se limite d'abord aux fonctions positives. Les résultats sont énoncés pour les fonctions continues sur $[a,b[$ avec $a in RR$ et $b in RR union {+oo}$ ; les résultats correspondants sont valables sur $]a,b]$.

#remark[
  Si $f$ est négative, on peut étudier $-f$, qui est positive : $integral_a^b f$ converge si et seulement si $integral_a^b -f$ converge.

  Par indépendance du point initial, il suffit que $f$ soit positive sur $[c,b[$ pour un certain $c in [a,b[$.
]

#proposition(title: "Critère de convergence des intégrales positives")[
  Soit $f:[a,b[->RR$ continue et positive. L'intégrale $integral_a^b f(t) dif t$ converge si et seulement si $F:x mapsto integral_a^x f(t) dif t$ est majorée sur $[a,b[$.
]

#proof[
  Pour tout $x in [a,b[$, $F'(x)=f(x)>=0$. Ainsi $F$ est croissante et admet une limite en $b$, éventuellement infinie :

  $
  lim_(x->b) F(x)=cases(sup { F(x) | x in [a,b[ } & "si" F "est majorée",
    +oo & "sinon").
  $

  La convergence équivaut donc à la majoration de $F$.
]

== 1. Théorème de comparaison : majoration

// Photos 05–06.
#theorem[
  Soient $f,g:[a,b[->RR$ continues, avec $0<=f<=g$ sur $[a,b[$ ou au moins sur $[c,b[$ pour $c in [a,b[$.
  - Si $integral_a^b g(t) dif t$ converge, alors $integral_a^b f(t) dif t$ converge.
  - Si $integral_a^b f(t) dif t$ diverge, alors $integral_a^b g(t) dif t$ diverge.

  Lorsque la domination est vérifiée sur tout $[a,b[$ et que les deux intégrales convergent,

  $
  integral_a^b f(t) dif t<=integral_a^b g(t) dif t.
  $
]

#proof[
  Supposons $0<=f<=g$ sur tout $[a,b[$. Par croissance de l'intégrale, pour tout $x in [a,b[$,

  $
  0<=integral_a^x f(t) dif t<=integral_a^x g(t) dif t.
  $

  Si l'intégrale de $g$ converge, la fonction $x mapsto integral_a^x g(t) dif t$ est majorée, donc celle associée à $f$ également. Le critère précédent donne la convergence de l'intégrale de $f$. En passant à la limite, on obtient l'inégalité annoncée. La seconde implication est la contraposée de la première.

  Si la domination n'est vérifiée que sur $[c,b[$, on applique le raisonnement à partir de $c$, puis on utilise l'indépendance du point initial pour conclure sur la nature des intégrales.
]

#example[
  Étudions $integral_1^(+oo) (1-cos(t))/t^2 dif t$. L'intégrande est continue sur $[1,+oo[$ et on a, pour tout $t>=1$,

  $
  0<=1-cos(t)<=2, quad
  0<=(1-cos(t))/t^2<=2/t^2.
  $

  Or $integral_1^(+oo) (2 dif t)/t^2$ converge d'après le critère de Riemann ($alpha=2>1$). Par comparaison, l'intégrale étudiée converge.
]

#example[
  Étudions $integral_1^(+oo) ln(t)/t^(5/6) dif t$. Pour $t>=e$, $ln(t)>=ln(e)=1$ par croissance de $ln$. Donc

  $
  0<=1/t^(5/6)<=ln(t)/t^(5/6).
  $

  L'intégrale $integral_1^(+oo) (dif t)/t^(5/6)$ diverge ($alpha=5/6<=1$). Par comparaison, l'intégrale étudiée diverge.
]

== 2. Théorème de comparaison : équivalence

// Photos 07–09.
#theorem[
  Soient $f,g:[a,b[->RR$ continues et positives au voisinage de $b$. Si $f tilde.op_b g$, alors $integral_a^b f(t) dif t$ et $integral_a^b g(t) dif t$ sont de même nature.
]

#proof[
  Par définition de l'équivalence, il existe une fonction $ell$ définie au voisinage de $b$ telle que $f(x)=ell(x)g(x)$ et $lim_(x->b)ell(x)=1$. Il existe donc $A in [a,b[$ tel que pour tout $x in [A,b[$,

  $
  1/2<=ell(x)<=3/2.
  $

  Comme $g(x)>=0$, on obtient

  $
  0<=1/2 g(x)<=f(x)<=3/2 g(x).
  $

  Si l'intégrale de $g$ converge, celle de $3/2 g$ converge aussi, donc celle de $f$ converge par comparaison. Si l'intégrale de $f$ converge, celle de $1/2 g$ converge et donc celle de $g$ également.
]

#example[
  Soit $alpha>0$. Étudions $integral_1^(+oo) sqrt(t)/(1+t^alpha) dif t$. La fonction est continue et positive sur $[1,+oo[$. Comme $t^alpha->+oo$,

  $
  1+t^alpha tilde.op_(+oo) t^alpha, quad
  sqrt(t)/(1+t^alpha) tilde.op_(+oo) 1/t^(alpha-1/2).
  $

  D'après le critère de Riemann et le théorème de comparaison par équivalence, l'intégrale converge si et seulement si $alpha-1/2>1$, c'est-à-dire $alpha>3/2$.
]

#example[
  Soit $alpha>0$. Étudions $integral_0^1 ln(1+t^alpha)/(1-cos(t)) dif t$. L'intégrande est continue et positive sur $]0,1]$ car $ln(1+t^alpha)>0$ et $1-cos(t)>0$.

  Puisque $t^alpha->0$ lorsque $t->0^+$, le développement $ln(1+x)=x+o(x)$ donne $ln(1+t^alpha)=t^alpha+o(t^alpha)$. De plus, $1-cos(t) tilde.op_0 t^2/2$. Ainsi

  $
  ln(1+t^alpha)/(1-cos(t)) tilde.op_0 (2 t^alpha)/t^2
  =2/t^(2-alpha).
  $

  L'intégrale de Riemann associée converge si et seulement si $2-alpha<1$. L'intégrale étudiée converge donc si et seulement si $alpha>1$.
]

#proposition(title: "Critère pratique")[
  - Soit $f:[A,+oo[->RR$ continue. Si $f(t) tilde.op_(+oo) c/t^alpha$ pour $c!=0$ et $alpha in RR$, alors $f$ est du signe de $c$ à partir d'un certain $B>=A$ et $integral_A^(+oo) f(t) dif t$ converge si et seulement si $alpha>1$.
  - Soit $A>0$ et $f:]0,A]->RR$ continue. Si $f(t) tilde.op_0 c/t^alpha$ pour $c!=0$, alors $f$ est du signe de $c$ sur un intervalle $]0,B]$ avec $0<B<=A$ et $integral_0^A f(t) dif t$ converge si et seulement si $alpha<1$.
]

En effet, le quotient par $c/t^alpha$ tend vers $1$ et devient donc positif au voisinage de la borne impropre. On applique le théorème de comparaison à $f$ ou à $-f$ suivant le signe de $c$, et le critère de Riemann.

== 3. Théorème de comparaison : négligeabilité

// Photo 09.
#theorem[
  Soient $f,g:[a,b[->RR$ continues et positives, au moins au voisinage de $b$. Si $f=o(g)$ en $b$ et si $integral_a^b g(t) dif t$ converge, alors $integral_a^b f(t) dif t$ converge.
]

#proof[
  Par définition, il existe une fonction $delta$ au voisinage de $b$ telle que $f(x)=delta(x)g(x)$ et $delta(x)->0$ lorsque $x->b$. On a donc $delta(x)<=1$ au voisinage de $b$. Puisque $g>=0$, il en découle $0<=f(x)<=g(x)$ sur un intervalle $[A,b[$.

  Le théorème de comparaison par majoration assure la convergence de l'intégrale de $f$.
]

== 4. Comparaison série–intégrale

// Photos 09–10.
#theorem[
  Soit $n_0 in NN$ et $f:[n_0,+oo[->RR$ continue, positive et décroissante. Alors la série $sum_(k>=n_0) f(k)$ et l'intégrale $integral_(n_0)^(+oo) f(x) dif x$ sont de même nature.

  Si elles convergent, on a

  $
  sum_(k=n_0+1)^(+oo) f(k)
  <=integral_(n_0)^(+oo) f(x) dif x
  <=sum_(k=n_0)^(+oo) f(k).
  $
]

#proof[
  Pour tout entier $k>=n_0$ et $x in [k,k+1]$, la décroissance de $f$ donne $f(k+1)<=f(x)<=f(k)$. Intégrons cette inégalité sur $[k,k+1]$ :

  $
  f(k+1)<=integral_k^(k+1) f(x) dif x<=f(k).
  $

  En sommant pour $k$ de $n_0$ à $N$, on obtient, pour $N>=n_0$,

  $
  sum_(k=n_0+1)^(N+1) f(k)
  <=integral_(n_0)^(N+1) f(x) dif x
  <=sum_(k=n_0)^N f(k). quad (*)
  $

  Si la série converge, ses sommes partielles sont majorées par sa somme car $f>=0$. D'après $(*)$, les intégrales tronquées aux entiers sont aussi majorées. Pour tout $x>=n_0$, choisissons un entier $N>=n_0$ tel que $x<=N+1$. Par positivité de $f$,

  $
  integral_(n_0)^x f
  <=integral_(n_0)^(N+1) f
  <=sum_(k=n_0)^(+oo)f(k).
  $

  Le critère des intégrales positives donne la convergence de l'intégrale.

  Réciproquement, si l'intégrale converge, alors

  $
  sum_(k=n_0+1)^N f(k)
  <=sum_(k=n_0+1)^(N+1) f(k)
  <=integral_(n_0)^(N+1) f(x) dif x
  <=integral_(n_0)^(+oo) f(x) dif x.
  $

  Les sommes partielles de la série à termes positifs sont majorées, donc la série $sum_(k>=n_0+1) f(k)$ converge. Il en est de même de $sum_(k>=n_0)f(k)$.

  En cas de convergence, on fait tendre $N$ vers $+oo$ dans $(*)$ et on obtient l'encadrement annoncé.
]
