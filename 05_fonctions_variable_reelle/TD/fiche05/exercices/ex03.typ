// source-confidence: high
// source-note: photos du lot 11.56.53, pages 06–07. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 
// source-verification: expression sin(1/x) confirmée par le sujet ; les deux suites explicites complètent la justification de non-limite.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 3 — Fonction oscillante intégrable

Soit $f:[0,1]->RR$ définie par $f(0)=0$ et $f(x)=sin(1/x)$ pour $x>0$.

== 1. Régularité

Pour tout $x in [0,1]$, $abs(f(x))<=1$. De plus, $f$ est de classe $C^infinity$ sur $]0,1]$. Elle ne possède cependant aucune limite à droite en 0 : pour $n$ assez grand,
$
x_n=1/(pi/2+2n pi), quad y_n=1/(3pi/2+2n pi)
$
tendent vers 0, tandis que $f(x_n)=1$ et $f(y_n)=-1$. Donc $f$ n'est pas continue par morceaux sur $[0,1]$.

== 2. Intégrabilité par encadrement

*Rappel (PIE).* Si $g_n,h_n:[a,b]->RR$ sont intégrables, $g_n<=f<=h_n$ et $integral_a^b(h_n-g_n)->0$, alors $f$ est intégrable et
$
integral_a^b f = lim_(n->infinity) integral_a^b g_n
= lim_(n->infinity) integral_a^b h_n.
$

Pour $n in NN^*$, définissons deux fonctions :
$
g_n(x)=cases(-1 "si" 0<=x<1/n, f(x) "si" 1/n<=x<=1),
$
$
h_n(x)=cases(1 "si" 0<=x<1/n, f(x) "si" 1/n<=x<=1).
$
Elles sont continues par morceaux (subdivision $0,1/n,1$ lorsque $n>1$), et $g_n<=f<=h_n$. La différence $h_n-g_n$ vaut 2 sur $[0,1/n[$ et 0 ailleurs. Donc
$
integral_0^1 (h_n-g_n) = 2/n -> 0.
$
Le critère PIE s'applique et $f$ est intégrable au sens de Riemann.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 06–07. 
]
