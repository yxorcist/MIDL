// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 3.
 // source-note: premier lot FVR, photos « Exercice 3 » : équivalent de sin(x^alpha), continuité, cas de dérivabilité.
// source-verification: séparation correcte des trois régimes alpha>2, alpha=2, 1<alpha<2.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 3 — Régularité de $sin(x^alpha)/x$ au voisinage de $0$

Soit $alpha>1$ et la fonction $f_alpha:RR_+->RR$ définie par
$
f_alpha(0)=0,
quad
f_alpha(x)=sin(x^alpha)/x quad "si" x>0.
$

== 1. Continuité sur $RR_+$

La fonction $f_alpha$ est continue en $0$ si et seulement si
$
f_alpha(0)=lim_(x->0^+) f_alpha(x).
$

On a $f_alpha(0)=0$.

Lorsque $x->0^+$, $x^alpha->0$ et $sin(x^alpha) "∼" x^alpha$. Donc
$
f_alpha(x)=sin(x^alpha)/x "∼" x^alpha/x=x^(alpha-1).
$

Puisque $alpha>1$, on a $alpha-1>0$. Ainsi,
$
lim_(x->0^+) f_alpha(x)=lim_(x->0^+) x^(alpha-1)=0=f_alpha(0).
$

Donc $f_alpha$ est continue en $0$.

De plus, elle est continue sur $RR_+^*$ par composition et quotient de fonctions continues, le dénominateur $x$ ne s'annulant pas.

Ainsi, $f_alpha$ est continue sur $RR_+$.

== 2. Dérivabilité à droite en $0$

Calculons le taux d'accroissement en $0$. Puisque $f_alpha(0)=0$, on peut réutiliser directement l'équivalent $f_alpha(x) "∼" x^(alpha-1)$ obtenu pour la continuité. Lorsque $x->0^+$ :
$
(f_alpha(x)-f_alpha(0))/(x-0)
=f_alpha(x)/x
"∼" x^(alpha-1)/x=x^(alpha-2).
$

L'équivalent permet de ramener la limite du taux d'accroissement à celle de la puissance $x^(alpha-2)$. On distingue trois cas selon le signe de $alpha-2$.

*Cas 1 :* $alpha-2>0 <=> alpha>2$.

$
lim_(x->0^+) x^(alpha-2)=0.
$

Donc $f_alpha$ est dérivable à droite en $0$ et $f'_(alpha,d)(0)=0$.

*Cas 2 :* $alpha-2=0 <=> alpha=2$.

$
lim_(x->0^+) x^(alpha-2)=lim_(x->0^+) x^0=1.
$

Donc $f_alpha$ est dérivable à droite en $0$ et $f'_(alpha,d)(0)=1$.

*Cas 3 :* $alpha-2<0 <=> alpha<2$ (avec $alpha>1$ par hypothèse).

$
lim_(x->0^+) x^(alpha-2)=lim_(x->0^+) 1/x^(2-alpha)=+infinity.
$

La limite n'étant pas finie, $f_alpha$ n'est pas dérivable à droite en $0$.

*Conclusion :* $f_alpha$ est dérivable à droite en $0$ si et seulement si $alpha>=2$.

== Synthèse

#table(
  columns: (1fr,1fr,1.5fr),
  inset: 6pt,
  [*Paramètre*],[*Continuité en $0$*],[*Dérivée à droite en $0$*],
  [$1<alpha<2$],[Oui],[N'existe pas (limite $+infinity$)],
  [$alpha=2$],[Oui],[$1$],
  [$alpha>2$],[Oui],[$0$],
)

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Sujet officiel et photographies de l'exercice 3. La valeur critique est $alpha=2$, pas $alpha=1$ (qui ne concerne que la continuité).
]
