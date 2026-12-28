// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, page 06
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 3 — Inverse par Cayley–Hamilton

$ A=mat(5,5,1;-3,-2,-2;-3,-4,0). $
En adoptant la convention monique du polynôme caractéristique,
$ chi_A(X)=det(X I_3-A)=X^3-3X^2+4. $
Le théorème de Cayley–Hamilton donne
$ A^3-3A^2+4I_3=0. $
Ainsi $A(3A-A^2)=4I_3$ (les deux facteurs commutent). Il s'ensuit que $A$ est inversible et
$ A^(-1)=1/4 (3A-A^2). $
Le calcul donne
$ A^2=mat(7,11,-5;-3,-3,1;-3,-7,5), $
$ A^(-1)=1/4 mat(8,4,8;-6,-3,-7;-6,-5,-5). $
On vérifie directement que $A A^(-1)=I_3$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, page 06. L'entrée (3,2) de l'inverse est corrigée et la matrice vérifiée par multiplication.
]
