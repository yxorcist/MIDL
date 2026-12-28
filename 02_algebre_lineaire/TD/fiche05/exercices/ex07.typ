// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 11–12
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 7 — Trigonalisation et puissances

$ A=mat(1,-1,1;1,2,0;1,1,1). $

== 1–2. Polynôme caractéristique et trigonalisation
$ chi_A(X)=(X-1)^2(X-2). $
Le polynôme est scindé sur $RR$, donc $phi$ est trigonalisable. Les multiplicités algébriques de 1 et 2 sont respectivement 2 et 1.

== 3–4. Espaces propres
Le système $(A-2I_3)u=0$ donne $x=0$ et $y=z$. On choisit $u=(0,1,1)$. Pour 1,
$ A-I_3=mat(0,-1,1;1,1,0;1,1,0). $
Les deux premières lignes sont indépendantes ; le rang vaut 2 et $dim E_1=1<2$. Donc $phi$ n'est pas diagonalisable.

== 5–6. Base et matrice triangulaire
Soient $v=(1,-1,-1)$ et $w=(-1,0,1)$. La matrice des vecteurs colonnes est
$ P=mat(0,1,-1;1,-1,0;1,-1,1), quad det(P)=-1. $
Ainsi $cal(B)=(u,v,w)$ est une base. Les produits donnent $A u=2u$, $A v=v$ et $A w=v+w$. D'où
$ T="Mat"_cal(B)(phi)=mat(2,0,0;0,1,1;0,0,1). $

== 7–9. Décomposition et puissances
$ D=mat(2,0,0;0,1,0;0,0,1), quad E=mat(0,0,0;0,0,1;0,0,0). $
$ T=D+E, quad D E=E D=E, quad E^2=0. $
Ainsi $D^n E=E$ pour $n>=1$ et $E^n=0$ pour $n>=2$. Le binôme de Newton s'applique puisque $D$ et $E$ commutent :
$ T^n=D^n+n D^(n-1)E=D^n+n E $
pour $n>=1$ (aussi valable pour $n=1$), et
$ T^n=mat(2^n,0,0;0,1,n;0,0,1). $

== 10. Puissances de A
$ P^(-1)=mat(1,0,1;1,-1,1;0,-1,1). $
$ A^n=P T^n P^(-1)=mat(1,-n,n;2^n-1,n+1,2^n-n-1;2^n-1,n,2^n-n). $
La formule est aussi valable pour $n=0$ ; elle donne $I_3$. Pour $n=1$ elle redonne $A$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 11–12. Le dernier produit manuscrit était erroné ; il est recalculé et vérifié symboliquement.
]
