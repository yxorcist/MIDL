// source-note: Énoncé TD04_changements-de-bases-diagonalisation.pdf et notes manuscrites 11.56.57, pages 01–02
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 9 — Diagonalisation sur les polynômes

== 1. Existence et unicité
La famille $cal(B)=(1,X,X^2,X^3)$ est une base de $CC_3[X]$. Les quatre images prescrites déterminent donc une unique application linéaire $phi$.

== 2. Matrice
Dans $cal(B)$, les images de $1,X,X^2,X^3$ sont respectivement $1+i X^3$, $X+i X^2$, $X+i X^2$, $1+i X^3$. D'où
$ M=mat(1,0,0,1;0,1,1,0;0,i,i,0;i,0,0,i). $

== 3. Images et valeurs propres
$ phi(1+i X^3)=(1+i)(1+i X^3), $
$ phi(X+i X^2)=(1+i)(X+i X^2), $
$ phi(X^3-1)=0, quad phi(X^2-X)=0. $
Ainsi $lambda=1+i$ et $mu=0$ sont deux valeurs propres, chacune associée à deux vecteurs linéairement indépendants.

== 4. Dimensions et diagonalisation
Les deux espaces propres sont en somme directe et leurs dimensions sont au moins 2. Leur somme est au plus 4. Ainsi
$ E_(1+i)="Vect"(1+i X^3,X+i X^2), $
$ E_0="Vect"(X^3-1,X^2-X). $
Chacun est de dimension 2. La réunion des deux bases forme une base de $CC_3[X]$ : $phi$ est diagonalisable.

== 5. Matrices diagonales et puissances
Dans la base propre $cal(F)=(1+i X^3,X+i X^2,X^3-1,X^2-X)$,
$ D=mat(1+i,0,0,0;0,1+i,0,0;0,0,0,0;0,0,0,0), $
$ P=mat(1,0,-1,0;0,1,0,-1;0,i,0,1;i,0,1,0), $
$ P^(-1)=1/(1+i) mat(1,0,0,1;0,1,1,0;-i,0,0,1;0,-i,1,0). $
$ M=P D P^(-1). $
Pour tout $n>=1$,
$ D^n="diag"((1+i)^n,(1+i)^n,0,0), $
$ M^n=(1+i)^(n-1) M. $
En effet $M^2=(1+i)M$, ce qui fournit aussi une preuve directe par récurrence. Pour $n=0$, $D^0=M^0=I_4$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD04_changements-de-bases-diagonalisation.pdf et notes manuscrites 11.56.57, pages 01–02. La matrice inverse et les puissances, laissées incomplètes sur la photo, sont calculées et vérifiées.
]
