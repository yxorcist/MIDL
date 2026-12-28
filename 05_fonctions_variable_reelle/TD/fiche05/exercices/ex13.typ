// source-confidence: high
// source-note: photos du lot 11.56.53, pages 13–14. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 13 — Identité de l’arc tangente et intégrale

== 1. Identité

Soit $phi(x)=arctan x+arctan(1/x)$ sur $RR_+^*$. La fonction est dérivable et
$
phi'(x)=1/(1+x^2)-1/x^2 dot 1/(1+1/x^2)=0.
$
Elle est donc constante sur cet intervalle. Or $phi(1)=pi/2$. Ainsi
$
forall x>0, quad arctan(1/x)=pi/2-arctan x.
$
Pour $x<0$, l'identité correspondante est $arctan(1/x)=-pi/2-arctan x$ par imparité.

== 2. Intégrale

Soit $I=integral_(1/2)^2 (1+1/x^2)arctan x dif x$. Le changement $u=1/x$ renverse les bornes ; $dif x=-dif u/u^2$. D'où
$
I&=integral_(1/2)^2 (1+1/u^2)arctan(1/u) dif u \
&=pi/2 integral_(1/2)^2(1+1/u^2) dif u-I.
$
Par conséquent,
$
I=pi/4 [u-1/u]_(1/2)^2=3pi/4.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 13–14. 
]
