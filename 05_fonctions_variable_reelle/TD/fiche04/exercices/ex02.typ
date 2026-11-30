// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 2.
 // source-note: premier lot FVR, photo « Exercice 2 » : prolongement de x^x à droite en zéro et pente divergente.
// source-verification: comparaison de exp(x ln x)-1 à x ln x.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 2 — Prolongement de $x^x$ en $0$

On considère
$
f:RR_+^* -> RR,quad f(x)=x^x.
$

== 1. Prolongement par continuité

Pour tout $x>0$,
$
f(x)=x^x=e^(x ln x).
$

Par croissances comparées,
$
lim_(x->0^+) x ln x=0.
$

Par continuité de l'exponentielle,
$
lim_(x->0^+) f(x)=e^0=1.
$

Ainsi, $f$ est prolongeable par continuité en $0$ en posant $f(0)=1$.

== 2. Dérivabilité à droite en $0$

Pour $0<x<1$, calculons le taux d'accroissement :
$
(f(x)-f(0))/(x-0)=(e^(x ln x)-1)/x.
$

On connaît la limite usuelle de l'exponentielle :
$
lim_(t->0) (e^t-1)/t=1.
$

On reconnaît au numérateur $e^(x ln x)-1$ la forme $e^t-1$. Pour retrouver le quotient de la limite usuelle, il faut faire apparaître $x ln x$ au dénominateur.

On divise donc par $ln x$ et on compense en multipliant par $ln x$ (non nul pour $0<x<1$) :
$
(f(x)-f(0))/x
=(e^(x ln x)-1)/(x ln x) dot ln x.
$

On pose donc $t=x ln x$. D'après la question précédente, lorsque $x->0^+$, $t->0^-$.

Ainsi, lorsque $x->0^+$,
$
(e^t-1)/t -> 1
quad "et" quad
ln x -> -infinity.
$

Par produit,
$
lim_(x->0^+) (f(x)-f(0))/x
=lim_(x->0^+) ((e^t-1)/t dot ln x)
=-infinity.
$

La limite du taux d'accroissement n'étant pas finie, le prolongement de $f$ n'est pas dérivable à droite en $0$.

*Interprétation géométrique :* le graphe admet une demi-tangente verticale au point $(0,1)$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé officiel et photo de l'exercice 2. La limite du quotient est justifiée par l'équivalent $e^t-1 "∼" t$ et non par une substitution indéterminée.
]
