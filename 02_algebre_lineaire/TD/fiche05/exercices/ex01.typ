// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 04–05
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 1 — Matrice de 1 et polynôme annulateur

Pour $n>=2$, $U$ est la matrice $n times n$ dont tous les coefficients valent 1 ; $phi$ est l'endomorphisme associé.

== 1. Valeurs propres et diagonalisation
- Toutes les colonnes de $U$ sont identiques et non nulles ; $"rg"(U)=1$. Le théorème du rang donne $dim ker(phi)=n-1$. Ainsi 0 est valeur propre de multiplicité au moins $n-1$.
- Pour $v=(1,dots,1)$, $phi(v)=n v$. Donc $n$ est valeur propre.
- Il s'ensuit que $m(0)=n-1$ et $m(n)=1$. Les espaces propres ont dimensions $n-1$ et 1, donc $phi$ est diagonalisable.
$ E_0=\{(x_1,dots,x_n) in RR^n | sum_(k=1)^n x_k=0\}, $
$ E_n="Vect"(v). $

== 2. Polynôme annulateur
Chaque coefficient de $U^2$ est la somme de $n$ produits égaux à 1. Ainsi
$ U^2=n U, quad P(X)=X(X-n), quad P(U)=0. $
Le polynôme $P$ est scindé à racines simples sur $RR$, donc $U$ est diagonalisable et son spectre est inclus dans $\{0,n\}$. Si une seule valeur propre existait, la diagonalisabilité imposerait $U=0$ ou $U=n I_n$, impossibles puisque $n>=2$ et les coefficients hors diagonale valent 1. Le spectre est donc exactement $\{0,n\}$ et le polynôme minimal vaut $X(X-n)$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 04–05. 
]
