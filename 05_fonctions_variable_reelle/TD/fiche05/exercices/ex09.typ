// source-confidence: high
// source-note: photos du lot 11.56.53, pages 11–13. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 
// source-verification: le sujet confirme le signe de f1. Les questions 7 et 8 sont complétées d’après l’énoncé officiel (pas de correction manuscrite complète).
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 9 — Calcul de primitives

Dans chaque cas, les primitives sur l'intervalle considéré sont obtenues en ajoutant une constante arbitraire $lambda in RR$.

== 1. Somme de puissances

Sur $[-1,+infinity[$, $f_1(x)=x^3+sqrt(x+1)-3/((x+2)^3 sqrt(x+2))$. Une famille de primitives est
$
F_(1,lambda)(x)=x^4/4+2/3 (x+1)^(3/2)+6/5 (x+2)^(-5/2)+lambda.
$
Sa dérivée vaut
$
F_(1,lambda)'(x)=x^3+sqrt(x+1)-3(x+2)^(-7/2).
$
La dérivée à la borne $-1$ est comprise à droite.

== 2. Exponentielle de base $a$

Sur $RR$, pour $a>0$, $f_2(x)=a^(2x)=e^(2ln(a)x)$. Si $a!=1$,
$
F_(2,lambda)(x)=e^(2ln(a)x)/(2ln(a))+lambda.
$
Si $a=1$, la primitive est $x+lambda$.

== 3. Composition d'une puissance

Sur $RR$, $f_3(x)=x(1+x^2)^(2/3)$. On reconnaît la dérivée de $1+x^2$ et on obtient
$
F_(3,lambda)(x)=3/10 (1+x^2)^(5/3)+lambda.
$

== 4. Intégration par parties

Sur $RR_+^*$, $f_4(x)=x^5 ln x$. Le TFA fournit une primitive $integral_1^x t^5 ln t dif t$. Par intégration par parties,
$
integral_1^x t^5 ln t dif t
=[t^6/6 ln t]_1^x-integral_1^x t^5/6 dif t.
$
Les primitives sont donc
$
F_(4,lambda)(x)=x^6 ((ln x)/6-1/36)+lambda.
$

== 5. Arc sinus

Sur $]-1,1[$, $f_5(x)=arcsin'(x)(arcsin x)^2=(arcsin x)^2/sqrt(1-x^2)$, d'où
$
F_(5,lambda)(x)=1/3 (arcsin x)^3+lambda.
$

== 6. Arc tangente

Par intégration par parties, sur $RR$,
$
integral_0^x arctan t dif t
&=[t arctan t]_0^x-integral_0^x t/(1+t^2) dif t \
&=x arctan x-1/2 ln(1+x^2).
$
Donc $F_(6,lambda)(x)=x arctan x-1/2 ln(1+x^2)+lambda$.

== 7. Polynôme et exponentielle

*Complément d'après l'énoncé officiel :* seul un fragment biffé est visible dans les notes.

Sur $RR$, $f_7(x)=(x^2+x)e^(a x)$ avec $a>0$. On cherche une primitive sous la forme $P(x)e^(a x)$ avec $P$ de degré 2. L'identité $P'+a P=x^2+x$ donne
$
P(x)=x^2/a+(a-2)/a^2 x+(2-a)/a^3.
$
Donc $F_(7,lambda)(x)=P(x)e^(a x)+lambda$.

== 8. Produit trigonométrique et logarithme

*Complément d'après l'énoncé officiel :* la correction manuscrite ne figure pas dans le lot.

Sur chaque composante $I_k=](2k-1)pi,(2k+1)pi[$ du domaine, $k in ZZ$, on intègre $f_8(x)=cos x ln(1+cos x)$ par parties :
$
integral cos x ln(1+cos x) dif x
=sin x ln(1+cos x)+integral sin^2 x/(1+cos x) dif x.
$
Comme $sin^2 x/(1+cos x)=1-cos x$, les primitives valent
$
F_(8,lambda_k)(x)=sin x ln(1+cos x)+x-sin x+lambda_k.
$
La constante $lambda_k in RR$ est indépendante sur chaque composante.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 11–13. Les questions 7 et 8 sont des compléments à partir de l’énoncé officiel, non des transcriptions.
]
