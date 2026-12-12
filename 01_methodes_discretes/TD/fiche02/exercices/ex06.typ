#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.")

= Exercice 6

Soit $E subset.eq RR^2$ défini inductivement par la base $(3,5) in E$ et les règles :

- $R_1 : (x,y) arrow.r (x+2,y)$ ;
- $R_2 : (x,y) arrow.r (-x,y)$ ;
- $R_3 : (x,y) arrow.r (y,x)$.

== Dix éléments de E

En appliquant successivement $R_1$ à la base, on obtient :

$
(3,5), (5,5), (7,5), (9,5), (11,5),
$
$
(13,5), (15,5), (17,5), (19,5), (21,5).
$

== Égalité des ensembles

Posons $A = {(n,m) in ZZ^2 | n " et " m " impairs"}$.

Montrons que $E = A$ par double inclusion.

=== Validité : $E subset.eq A$

La base $(3,5)$ possède deux coordonnées entières impaires.
Les trois règles conservent cette propriété : ajouter $2$, changer le signe ou permuter les coordonnées préserve leur caractère entier impair.

Par induction structurelle, $E subset.eq A$.

=== Complétude : $A subset.eq E$

Construisons d'abord $(1,1)$ à partir de la base :

- De $(3,5)$ à $(1,5)$ : appliquer $R_2$, puis deux fois $R_1$.
- De $(1,5)$ à $(1,1)$ : appliquer $R_3$, puis $R_2$, puis trois fois $R_1$.

Ainsi $(1,1) in E$.

Soit $(n,m) in A$.

*Cas 1 : $n > 0$ et $m > 0$.*

Il existe $k_1,k_2 in NN$ tels que $n=2 k_1+1$ et $m=2 k_2+1$.

$
(1,1) arrow.r (n,1) arrow.r (1,n)
arrow.r (m,n) arrow.r (n,m).
$

Les règles appliquées sont, dans l'ordre : $R_1$ ($k_1$ fois), $R_3$, $R_1$ ($k_2$ fois), $R_3$.

*Cas 2 : $n < 0$ et $m < 0$.*

D'après le cas 1, $(-n,-m) in E$. En appliquant successivement $R_2$, $R_3$, $R_2$, $R_3$, on obtient :

$
(-n,-m) arrow.r (n,-m) arrow.r (-m,n)
arrow.r (m,n) arrow.r (n,m).
$

*Cas 3 : signes opposés.*

Sans perte de généralité, $n > 0$ et $m < 0$ (par symétrie, grâce à $R_3$).
D'après le cas 1, $(n,-m) in E$. En appliquant $R_3$, $R_2$, $R_3$ :

$
(n,-m) arrow.r (-m,n) arrow.r (m,n) arrow.r (n,m).
$

Les trois cas couvrent toutes les possibilités, car $0$ n'est pas impair.
Donc $A subset.eq E$.

Par double inclusion, $E=A$.
