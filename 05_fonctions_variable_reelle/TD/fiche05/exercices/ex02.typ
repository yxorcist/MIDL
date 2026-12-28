// source-confidence: high
// source-note: photos du lot 11.56.53, pages 05–06. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 2 — Théorème de la moyenne

Soit $f:[a,b]->RR$ continue, avec $a<b$.

== 1. Extrema

Le théorème des bornes atteintes fournit $x_1,x_2 in [a,b]$ tels que
$
forall x in [a,b], quad f(x_1)<=f(x)<=f(x_2).
$

== 2. Encadrement intégral

La fonction $f$ est intégrable sur $[a,b]$.

*Première méthode :* poser $e_1(x)=f(x_1)$ et $e_2(x)=f(x_2)$. Ces deux fonctions constantes sont en escalier et vérifient $e_1<=f<=e_2$. Par définition de l'intégrale,
$
integral_a^b e_1 <= integral_a^b f <= integral_a^b e_2.
$
Comme les deux intégrales extrêmes sont celles de constantes,
$
(b-a)f(x_1)<=integral_a^b f(x) dif x<=(b-a)f(x_2).
$

*Deuxième méthode :* appliquer directement la croissance de l'intégrale à la minoration et à la majoration de la question 1.

== 3. Valeur moyenne atteinte

Le réel $m=1/(b-a) integral_a^b f(x) dif x$ appartient à $[f(x_1),f(x_2)]$. Par continuité de $f$ entre $x_1$ et $x_2$, le TVI donne un $c$ situé entre eux tel que $f(c)=m$. Donc
$
exists c in [a,b], quad integral_a^b f(x) dif x=(b-a)f(c).
$
Interprétation : la hauteur moyenne du rectangle de même intégrale que la courbe est une valeur effectivement prise par $f$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 05–06. 
]
