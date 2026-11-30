// source-confidence: high
// source-note: TD04_fonctions-derivables.pdf, exercice 5, vérifié dans Google Drive.
// source-note: premier lot FVR, plusieurs photos « Exercice 5 » : continuité, taux d'accroissement, dérivées oscillantes.
// source-verification: calcul des dérivées pour x != 0 et vérification des limites en 0.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 5 — Fonctions oscillantes et régularité en $0$

On considère deux fonctions sur $RR$ :
$
f(x)=x^3 sin(1/x) quad "si" x!=0,
quad f(0)=0,
$
$
g(x)=x^3 sin(1/x^2) quad "si" x!=0,
quad g(0)=0.
$

Hors de $0$, les deux fonctions sont de classe $cal(C)^infinity$ par composition et produit de fonctions usuelles. Toute la difficulté est en $0$.

== 1. Continuité en $0$

On sait que $forall t in RR, abs(sin t)<=1$.

*Pour $f$*, si $x!=0$ :
$
abs(sin(1/x))<=1,
$
donc
$
0<=abs(x^3 sin(1/x))<=abs(x^3).
$
Ainsi, $0<=abs(f(x))<=abs(x^3)$.

Or $lim_(x->0) abs(x^3)=0$. Par encadrement,
$
lim_(x->0) f(x)=0=f(0).
$

*Pour $g$*, de la même façon :
$
abs(sin(1/x^2))<=1,
$
$
0<=abs(x^3 sin(1/x^2))<=abs(x^3).
$
Ainsi, $0<=abs(g(x))<=abs(x^3)$ et, par encadrement,
$
lim_(x->0) g(x)=0=g(0).
$

Donc $f$ et $g$ sont continues en $0$ et, par conséquent, sur $RR$.

== 2. Dérivabilité en $0$

On utilise le taux d'accroissement pour déterminer si les dérivées existent en $0$ et calculer leurs valeurs.

*Pour $f$*, si $x!=0$ :
$
(f(x)-f(0))/(x-0)
=(x^3 sin(1/x))/x
=x^2 sin(1/x).
$

Sa valeur absolue est majorée par $x^2$ :
$
0<=abs(x^2 sin(1/x))<=x^2.
$

Or $lim_(x->0) x^2=0$. Par encadrement,
$
lim_(x->0) (f(x)-f(0))/x=0.
$

Donc $f$ est dérivable en $0$ et $f'(0)=0$.

*Pour $g$*, si $x!=0$ :
$
(g(x)-g(0))/(x-0)
=(x^3 sin(1/x^2))/x
=x^2 sin(1/x^2).
$

De même, sa valeur absolue est majorée par $x^2$ qui tend vers $0$. Par encadrement,
$
lim_(x->0) (g(x)-g(0))/x=0.
$

Donc $g$ est dérivable en $0$ et $g'(0)=0$.

Ainsi, $f$ et $g$ sont dérivables sur $RR$.

== 3. Sont-elles de classe $cal(C)^1$ ?

On connaît déjà $f'(0)=g'(0)=0$. On calcule maintenant les dérivées pour $x!=0$ afin de vérifier si elles sont continues en $0$.

*Pour $f$*, par dérivation d'un produit :
$
f'(x)=(x^3 sin(1/x))'
$
$
=3x^2 sin(1/x)+x^3 (-1/x^2) cos(1/x)
$
$
=3x^2 sin(1/x)-x cos(1/x).
$

Par inégalité triangulaire et majorations usuelles,
$
0<=abs(f'(x))<=3x^2+abs(x).
$

Le majorant tend vers $0$ lorsque $x->0$. Par encadrement,
$
lim_(x->0) f'(x)=0=f'(0).
$

Donc $f'$ est continue en $0$. Elle est aussi continue sur $RR^*$ par opérations usuelles. Ainsi $f$ est de classe $cal(C)^1$ sur $RR$.

*Pour $g$*, par dérivation d'un produit :
$
g'(x)=(x^3 sin(1/x^2))'
$
$
=3x^2 sin(1/x^2)+x^3 (-2/x^3) cos(1/x^2)
$
$
=3x^2 sin(1/x^2)-2 cos(1/x^2).
$

Le premier terme tend vers $0$ par encadrement. Le second terme n'admet pas de limite en $0$.

En effet, pour $n>=1$, posons
$
x_n=1/sqrt(2n pi), quad y_n=1/sqrt((2n+1)pi).
$

Les deux suites tendent vers $0$, mais
$
g'(x_n)=-2, quad g'(y_n)=2.
$

On obtient deux limites différentes, donc $g'$ n'admet pas de limite en $0$.

Ainsi, $g'$ n'est pas continue en $0$ et $g$ n'est pas de classe $cal(C)^1$ sur $RR$.

== 4. Deux fois dérivables ?

*Pour $f$*, on utilise le taux d'accroissement de $f'$ en $0$, avec $f'(0)=0$ :
$
(f'(x)-f'(0))/(x-0)
=(3x^2 sin(1/x)-x cos(1/x))/x
$
$
=3x sin(1/x)-cos(1/x).
$

Le premier terme tend vers $0$ par encadrement. Le second n'admet pas de limite : pour $u_n=1/(2n pi)$ et $v_n=1/((2n+1)pi)$, avec $n>=1$, on obtient respectivement les valeurs $-1$ et $1$ du taux d'accroissement.

Donc le taux d'accroissement de $f'$ n'admet pas de limite en $0$. Ainsi $f''(0)$ n'existe pas : $f$ n'est pas deux fois dérivable en $0$.

*Pour $g$*, on réutilise la question 3 : $g'$ n'est pas continue en $0$.

Or la dérivabilité de $g'$ en $0$ impliquerait sa continuité en $0$. Par contraposée, $g'$ n'est pas dérivable en $0$.

Donc $g''(0)$ n'existe pas : $g$ n'est pas deux fois dérivable en $0$.

== Bilan

#table(
  columns: (1.5fr,1fr,1fr),
  inset: 6pt,
  [*Propriété*],[$f$],[$g$],
  [Continue sur $RR$],[Oui],[Oui],
  [Dérivable sur $RR$],[Oui],[Oui],
  [De classe $cal(C)^1$ sur $RR$],[Oui],[Non],
  [Deux fois dérivable sur $RR$],[Non],[Non],
)

== À retenir — Les quatre tests

Pour une fonction $h$ définie au voisinage de $0$ :

- Continuité : comparer $lim_(x->0) h(x)$ à $h(0)$.
- Dérivabilité : calculer $lim_(x->0) (h(x)-h(0))/x$. Si cette limite existe et est finie, elle vaut $h'(0)$.
- Classe $cal(C)^1$ : après avoir établi la dérivabilité, comparer $lim_(x->0) h'(x)$ à la valeur $h'(0)$ déjà calculée. Il ne s'agit pas de recalculer la dérivée en $0$, mais d'étudier sa continuité. Pour conclure sur tout le domaine, vérifier également la continuité de la dérivée ailleurs.
- Dérivabilité seconde : appliquer le taux d'accroissement à $h'$ pour déterminer si $h''(0)$ existe.

Le même mécanisme se répète à chaque ordre, à condition que la dérivée précédente soit définie au voisinage du point :
$
h^(n)(a)=lim_(x->a) (h^(n-1)(x)-h^(n-1)(a))/(x-a),
quad n>=1,
$
lorsque cette limite existe et est finie.

La dérivabilité implique la continuité, mais pas la continuité de la dérivée.

*Attention :* une majoration par une fonction qui n'a pas de limite ne permet pas de conclure que la fonction majorée n'a pas de limite. Pour les oscillations, on peut exhiber deux suites tendant vers le même point et donnant des limites différentes.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Fiche officielle TD04, exercice 5, et photos manuscrites. Les suites oscillantes fournissent un contrôle rigoureux des conclusions qui étaient notées sans justification complète dans la copie.
]
