// source-note: Énoncé TD04_changements-de-bases-diagonalisation.pdf et notes manuscrites 11.56.57, page 03
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 10 — Symétrie dans un espace de matrices

Soit $E=cal(M)_2(K)$ pour $K=RR$ ou $CC$, et $phi:mat(a,b;c,d)|->mat(d,c;b,a)$.

== 1. Linéarité et matrice
Pour $A,B in E$ et $lambda in K$, $phi(lambda A+B)=lambda phi(A)+phi(B)$ par calcul coefficient par coefficient. Dans la base canonique ordonnée $(E_11,E_12,E_21,E_22)$,
$ A=mat(0,0,0,1;0,0,1,0;0,1,0,0;1,0,0,0). $

== 2. Espaces propres
$ phi(M)=M <=> a=d quad "et" quad b=c. $
Donc
$ E_1="Vect"(mat(1,0;0,1),mat(0,1;1,0)). $
De même,
$ phi(M)=-M <=> a=-d quad "et" quad b=-c, $
d'où
$ E_(-1)="Vect"(mat(-1,0;0,1),mat(0,-1;1,0)). $

== 3. Symétrie
$A^2=I_4$, donc $phi^2="id"_E$. Posons $F=E_1$ et $G=E_(-1)$. Les deux espaces propres sont en somme directe, de dimensions 2 et 2, donc $E=F plus.circle G$. Pour tout $M=f+g$,
$ phi(f+g)=f-g. $
Ainsi $phi$ est la symétrie par rapport à $F$, parallèlement à $G$. Dans les bases propres ci-dessus réunies, la matrice est $"diag"(1,1,-1,-1)$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD04_changements-de-bases-diagonalisation.pdf et notes manuscrites 11.56.57, page 03. Distinction entre les espaces F, G et leurs bases.
]
