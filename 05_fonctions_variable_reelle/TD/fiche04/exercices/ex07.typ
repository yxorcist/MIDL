// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 7.
 // source-note: premier lot FVR, photo « Exercice 7 » : minimum strictement positif de f' et TAF.
// source-verification: f'(x)>0 sur le compact [0,1], existence de m>0.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 7 — Minoration uniforme de la dérivée

On considère $f:[0,1]->RR$ de classe $C^1$, avec
$
f(0)=0,
quad
forall x in [0,1],quad f'(x)>0.
$

== 1. Trouver $m>0$ tel que $f'(x)>=m$

Comme $f$ est de classe $C^1$, $f'$ est continue sur le compact $[0,1]$.

Par le théorème des bornes atteintes (TBA),
$
exists x_0 in [0,1], quad m=f'(x_0)=min_(x in [0,1]) f'(x).
$

Par hypothèse, $f'(x_0)>0$, donc $m>0$.

Par définition du minimum,
$
forall x in [0,1], quad f'(x)>=m>0.
$

== 2. Montrer que $f(x)>=m x$

Soit $x in [0,1]$.

Si $x=0$, alors $f(0)=0=m dot 0$ : l'inégalité est vérifiée.

Si $x>0$, $f$ est continue sur $[0,x]$ et dérivable sur $]0,x[$.

Par le théorème des accroissements finis (TAF), il existe $c in ]0,x[$ tel que
$
f'(c)=(f(x)-f(0))/(x-0).
$

Comme $f(0)=0$, on obtient
$
f(x)=x f'(c).
$

Or, d'après la question 1, $c in [0,1]$, donc $f'(c)>=m$.

Puisque $x>0$, on multiplie cette inégalité par $x$ sans changer son sens :
$
f(x)=x f'(c)>=m x.
$

*Conclusion :*
$
forall x in [0,1], quad f(x)>=m x.
$

*Remarque.* La continuité est essentielle : une fonction simplement strictement positive sur un intervalle compact, mais non continue, n'admet pas nécessairement de minorant strictement positif.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Fiche officielle TD04, exercice 7 ; démonstration fondée sur les deux idées visibles dans la photographie : bornes atteintes et accroissements finis.
]
