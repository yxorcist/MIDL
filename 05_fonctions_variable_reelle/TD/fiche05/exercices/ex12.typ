// source-confidence: high
// source-note: photos du lot 11.56.53, pages 13. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 12 — Changements de variable

== 1. Première intégrale

$
I_1=integral_1^16 1/(sqrt(x)+x) dif x.
$
On pose $x=u^2$, donc $dif x=2u dif u$ et les bornes deviennent 1 et 4. Ainsi
$
I_1=integral_1^4 (2u)/(u+u^2) dif u
=2 integral_1^4 1/(1+u) dif u
=2(ln 5-ln 2).
$

== 2. Deuxième intégrale

$
I_2=integral_0^(ln 2) e^(3t)/(1+e^(2t)) dif t.
$
On pose $u=e^t$, donc $dif t=dif u/u$ et les bornes deviennent 1 et 2.
$
I_2&=integral_1^2 u^2/(1+u^2) dif u \
&=integral_1^2 (1-1/(1+u^2)) dif u \
&=1-arctan 2+pi/4.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 13. 
]
