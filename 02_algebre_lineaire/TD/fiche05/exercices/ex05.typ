// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 07–09
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 5 — Endomorphisme nilpotent

Soit $phi in cal(L)(RR^3)$ tel que $phi^3=0$.

== 1. Polynôme annulateur
$P(X)=X^3$ annule $phi$.

== 2. Cas où $phi^2!=0$
Il existe $v$ tel que $phi^2(v)!=0$.

(a) $phi(phi^2(v))=phi^3(v)=0$. Ainsi $phi^2(v) in ker(phi)$.

(b) Le noyau contient un vecteur non nul ; 0 est une valeur propre.

(c) Si $alpha_1 phi^2(v)+alpha_2 phi(v)+alpha_3 v=0$, appliquer $phi^2$ donne $alpha_3 phi^2(v)=0$, d'où $alpha_3=0$. En appliquant $phi$ à la relation restante, on obtient $alpha_2=0$, puis $alpha_1=0$. La famille $cal(B)=(phi^2(v),phi(v),v)$ est libre.

(d) Elle contient trois vecteurs dans un espace de dimension trois : c'est une base.

(e) Les images des vecteurs de la base valent respectivement $0$, $phi^2(v)$ et $phi(v)$. Donc
$ M="Mat"_cal(B)(phi)=mat(0,1,0;0,0,1;0,0,0). $

(f) Le polynôme caractéristique vaut $X^3$. La multiplicité algébrique de 0 vaut 3 et $"rg"(M)=2$, donc $dim E_0=1$.

(g) L'endomorphisme est trigonalisable (déjà triangulaire dans $cal(B)$), mais non diagonalisable puisque $dim E_0=1<3$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 07–09. 
]
