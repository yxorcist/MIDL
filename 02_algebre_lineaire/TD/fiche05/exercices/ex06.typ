// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 09–10
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 6 — Racines matricielles

$ A=mat(2,2;1,3). $

== 1. Diagonalisation
$ chi_A(X)=(X-1)(X-4). $
$ E_1="Vect"((-2,1)), quad E_4="Vect"((1,1)). $
Les racines distinctes rendent $A$ diagonalisable sur $RR$. En posant
$ P=mat(-2,1;1,1), quad P^(-1)=1/3 mat(-1,1;1,2), $
$ D=mat(1,0;0,4), $
on a $A=P D P^(-1)$.

== 2. Puissances entières
Pour $n>=1$,
$ A^n=1/3 mat(2+4^n,2(4^n-1);4^n-1,1+2 times 4^n). $
Ainsi
$ phi^n(x,y)=1/3 mat((2+4^n)x+2(4^n-1)y;(4^n-1)x+(1+2 times 4^n)y). $

== 3. Une racine n-ième à valeurs propres positives
Posons $t=4^(1/n)>0$. Alors
$ B_n=P mat(1,0;0,t)P^(-1)=1/3 mat(2+t,2(t-1);t-1,1+2t). $
Ses valeurs propres sont $1,t>0$ et $(B_n)^n=A$.

== 4. Toutes les racines carrées réelles
Si $M^2=A$, alors $M A=M^3=A M$. Donc $M$ préserve chacun des espaces propres unidimensionnels de $A$. Dans la base propre, $M=P "diag"(a,b)P^(-1)$, avec $a^2=1$ et $b^2=4$. Il y a exactement quatre choix réels. Les matrices sont
$ plus.minus 1/3 mat(4,2;1,5), quad plus.minus mat(0,2;1,1). $
Chaque matrice vérifie bien $M^2=A$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 09–10. Justification de l'exhaustivité ajoutée : commutation des racines avec A. Calculs vérifiés.
]
