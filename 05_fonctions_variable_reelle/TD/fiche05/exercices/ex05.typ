// source-confidence: high
// source-note: photos du lot 11.56.53, pages 09–10. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 5 — Limites par sommes de Riemann

== 1. Une somme

Pour $n in NN^*$, soit
$
U_n=sum_(i=1)^n i/(i^2+n^2)
=1/n sum_(i=1)^n frac(i/n,(i/n)^2+1).
$
Posons $f(x)=x/(x^2+1)$ sur $[0,1]$. Cette fonction est continue. La somme précédente est la somme de Riemann à droite de $f$, donc
$
lim_(n->infinity) U_n=integral_0^1 x/(1+x^2) dif x
=1/2 [ln(1+x^2)]_0^1=(ln 2)/2.
$

== 2. Un produit

Pour $n in NN^*$,
$
V_n=((2n)!/(n^n n!))^(1/n)
=(product_(i=1)^n (n+i)/n)^(1/n)>0.
$
On transforme le produit en somme avec le logarithme :
$
ln V_n=1/n sum_(i=1)^n ln(1+i/n).
$
Comme $g(x)=ln(1+x)$ est continue sur $[0,1]$, le théorème des sommes de Riemann donne
$
lim_(n->infinity) ln V_n=integral_0^1 ln(1+x) dif x
=[(1+x)ln(1+x)-(1+x)]_0^1=2ln 2-1.
$
Par continuité de l'exponentielle,
$
lim_(n->infinity) V_n=e^(2ln 2-1)=4/e.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 09–10. 
]
