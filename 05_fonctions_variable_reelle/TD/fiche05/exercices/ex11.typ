// source-confidence: high
// source-note: photos du lot 11.56.53, pages 14–15. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 11 — Identité trigonométrique et équivalent d’une somme

== 1. Identité trigonométrique

Pour tout $x in RR$,
$
cos(4x)&=cos^2(2x)-sin^2(2x) \
&=1-2sin^2(2x) \
&=1-2(2cos x sin x)^2.
$
Donc $cos^2 x sin^2 x=(1-cos(4x))/8$.

== 2. Intégrale

Soit $I=integral_0^1 x^2 sqrt(1-x^2) dif x$. On effectue le changement $x=sin t$, $t in [0,pi/2]$, $dif x=cos t dif t$. Sur cet intervalle, $sqrt(1-sin^2 t)=cos t$, car $cos t>=0$. Ainsi
$
I&=integral_0^(pi/2) sin^2 t cos^2 t dif t \
&=1/8 integral_0^(pi/2) (1-cos(4t)) dif t \
&=pi/16.
$

== 3. Équivalent

Soit $U_n=sum_(k=0)^(n-1) k^2 sqrt(n^2-k^2)$ pour $n in NN^*$. On pose $V_n=U_n/n^4$ et $phi(x)=x^2 sqrt(1-x^2)$ sur $[0,1]$. Alors
$
V_n=1/n sum_(k=0)^(n-1) (k/n)^2 sqrt(1-(k/n)^2)
=1/n sum_(k=0)^(n-1) phi(k/n).
$
La fonction $phi$ est continue. Par le théorème des sommes de Riemann,
$
V_n->integral_0^1 phi=pi/16.
$
La limite est non nulle, donc $U_n "∼" pi/16 n^4$ lorsque $n->infinity$ : on a $alpha=pi/16$ et $beta=4$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 14–15. 
]
