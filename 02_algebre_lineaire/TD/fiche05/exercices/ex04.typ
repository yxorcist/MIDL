// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, page 07
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 4 — Matrice par blocs et valeurs propres

Soient $J=1/2 mat(1,1;1,1)$ et $A=mat(0,J;J,0)$, écrite en blocs de taille $2 times 2$.

== 1. Puissances
$J^2=J$. Donc, en blocs,
$ A^2=mat(J,0;0,J), quad A^3=mat(0,J;J,0)=A. $

== 2. Polynôme annulateur
Le polynôme $P(X)=X(X-1)(X+1)$ annule $A$. Il est scindé à racines simples, donc $A$ est diagonalisable sur $RR$.

== 3. Valeurs propres et multiplicités
Le spectre est inclus dans $\{-1,0,1\}$. Comme $J$ est singulière, $A$ l'est également, donc $m_0>=1$. Par ailleurs, $"tr"(A)=0$ donne $m_1=m_(-1)$. Puisque $A$ est diagonalisable et non nulle, ces deux multiplicités ne peuvent pas être nulles. Avec $m_0+m_1+m_(-1)=4$, on obtient
$ m_0=2, quad m_1=m_(-1)=1. $

== 4. Polynôme caractéristique
$ chi_A(X)=X^2(X-1)(X+1). $

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, page 07. 
]
