// source-confidence: high
// source-note: photos du lot 11.56.53, pages 07–08. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 4 — Fonction de Dirichlet

Soit $f:[0,1]->RR$ définie par $f(x)=1$ si $x in QQ$ et $f(x)=0$ sinon.

== 1. Minorants en escalier

Soit $u<=f$ une fonction en escalier et $0=a_0<a_1<...<a_n=1$ une subdivision adaptée. Pour tout $i in {0,...,n-1}$, $u$ est constante, de valeur $lambda_i$, sur $]a_i,a_(i+1)[$.

Comme $RR without QQ$ est dense dans $RR$, il existe $z_i in ]a_i,a_(i+1)[$ irrationnel. Alors $lambda_i=u(z_i)<=f(z_i)=0$. Ainsi
$
integral_0^1 u=sum_(i=0)^(n-1) (a_(i+1)-a_i)lambda_i<=0.
$

== 2. Majorants en escalier

Soit $U>=f$ en escalier et une subdivision adaptée. La densité de $QQ$ dans $RR$ fournit un rationnel $r_i$ dans chaque intervalle ouvert. La valeur constante de $U$ sur cet intervalle vérifie $U(r_i)>=1$. Donc $U>=1$ sauf éventuellement aux points de subdivision.

En remplaçant $U$ par 1 aux points de subdivision, on obtient une fonction en escalier $tilde(U)>=1$ ayant la même intégrale que $U$. D'où
$
integral_0^1 U=integral_0^1 tilde(U)>=integral_0^1 1=1.
$

== 3. Non-intégrabilité

Dans les notations du cours, $A_-(f)$ et $A_+(f)$ sont les ensembles d'intégrales des minorants et majorants en escalier respectivement. On a
$
sup A_-(f)<=0<1<=inf A_+(f).
$
Les constantes 0 et 1 étant admissibles, les deux bornes sont en fait égales à 0 et à 1 respectivement. Elles sont distinctes : $f$ n'est pas intégrable au sens de Riemann.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 07–08. 
]
