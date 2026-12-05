// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 3 — Arbre binaire de décision

Une valuation $v : P -> {0, 1}$ attribue une valeur booléenne à chaque variable atomique. Son extension $overline(v)$ évalue les formules. On écrit $v models F$ lorsque $overline(v)(F) = 1$.

Une formule est consistante si au moins une valuation la rend vraie ; valide si toutes la rendent vraie ; inconsistante si aucune ne la rend vraie.

== Méthode principale : table de vérité

Pour $n$ variables distinctes, énumérer les $2^n$ valuations (comme un compteur binaire). Créer une colonne par sous-formule, puis les combiner de bas en haut dans l'arbre syntaxique. L'implication est fausse uniquement pour un antécédent vrai et un conséquent faux. Lire la dernière colonne : aucun 1 signifie inconsistante, au moins un 1 signifie consistante, uniquement des 1 signifie valide. Cette méthode systématique ne nécessite aucun choix stratégique de variable.

Le titre du sujet mentionne l'arbre binaire de décision ; la table de vérité justifie aussi les classifications. Les raisonnements courts sont conservés comme méthode complémentaire.

== Formule 1

$ F_1 = (q => (q => p)) $

=== Table de vérité

$A = (q => p)$

#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  align: center,
  inset: 3pt,
  [*p*], [*q*], [*A*], [*F1*],
  [1], [1], [1], [1],
  [1], [0], [1], [1],
  [0], [1], [0], [0],
  [0], [0], [1], [1],
)

*Bilan :* 3 valuations satisfaisantes sur 4. Consistante mais non valide.

=== Justification courte (complément)

Pour $q=0$, la formule vaut 1. Pour $q=1$, elle vaut $p$. Ainsi elle est consistante mais non valide : $q=1$, $p=0$ est un contre-exemple.

== Formule 2

$ F_2 = ((((p => r) and (q => r)) and (p or r)) => r) $

=== Table de vérité

$A = (p => r)$, $B = (q => r)$, $C = (p or r)$, $D = (A and B)$, $E = (D and C)$.

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  inset: 3pt,
  [*p*], [*q*], [*r*], [*A*], [*B*], [*C*], [*D*], [*E*], [*F2*],
  [1], [1], [1], [1], [1], [1], [1], [1], [1],
  [1], [1], [0], [0], [0], [1], [0], [0], [1],
  [1], [0], [1], [1], [1], [1], [1], [1], [1],
  [1], [0], [0], [0], [1], [1], [0], [0], [1],
  [0], [1], [1], [1], [1], [1], [1], [1], [1],
  [0], [1], [0], [1], [0], [0], [0], [0], [1],
  [0], [0], [1], [1], [1], [1], [1], [1], [1],
  [0], [0], [0], [1], [1], [0], [1], [0], [1],
)

*Bilan :* 8 valuations satisfaisantes sur 8. Consistante et valide (tautologie).

=== Justification courte (complément)

Si $r=1$, l'implication vaut 1. Si $r=0$, un antécédent vrai imposerait $p=1$ par $p or r$ et $p=0$ par $p => r$. Impossible. La formule est valide, donc consistante.

== Formule 3

$ F_3 = ((p and ((q => not p) and (q or r))) and (not r => q)) $

=== Table de vérité

$A = (q => not p)$, $B = (q or r)$, $C = (A and B)$, $D = (p and C)$, $E = (not r => q)$.

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  inset: 3pt,
  [*p*], [*q*], [*r*], [*A*], [*B*], [*C*], [*D*], [*E*], [*F3*],
  [1], [1], [1], [0], [1], [0], [0], [1], [0],
  [1], [1], [0], [0], [1], [0], [0], [1], [0],
  [1], [0], [1], [1], [1], [1], [1], [1], [1],
  [1], [0], [0], [1], [0], [0], [0], [0], [0],
  [0], [1], [1], [1], [1], [1], [0], [1], [0],
  [0], [1], [0], [1], [1], [1], [0], [1], [0],
  [0], [0], [1], [1], [1], [1], [0], [1], [0],
  [0], [0], [0], [1], [0], [0], [0], [0], [0],
)

*Bilan :* 1 valuation satisfaisante sur 8. Consistante mais non valide.

=== Justification courte (complément)

Si $p=0$, la formule est fausse. Si $p=1$, $q => not p$ impose $q=0$, puis $q or r$ impose $r=1$. Cette valuation satisfait aussi $not r => q$. Elle est donc consistante mais non valide.

== Formule 4

$ F_4 = (((p and not not not q) and r) and ((p => (t or q)) and not t)) $

=== Table de vérité

$A = not not not q$, $B = (p and A)$, $C = (B and r)$, $D = (t or q)$, $E = (p => D)$, $G = (E and not t)$.

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  inset: 3pt,
  [*p*], [*q*], [*r*], [*t*], [*A*], [*B*], [*C*], [*D*], [*E*], [*G*], [*F4*],
  [1], [1], [1], [1], [0], [0], [0], [1], [1], [0], [0],
  [1], [1], [1], [0], [0], [0], [0], [1], [1], [1], [0],
  [1], [1], [0], [1], [0], [0], [0], [1], [1], [0], [0],
  [1], [1], [0], [0], [0], [0], [0], [1], [1], [1], [0],
  [1], [0], [1], [1], [1], [1], [1], [1], [1], [0], [0],
  [1], [0], [1], [0], [1], [1], [1], [0], [0], [0], [0],
  [1], [0], [0], [1], [1], [1], [0], [1], [1], [0], [0],
  [1], [0], [0], [0], [1], [1], [0], [0], [0], [0], [0],
  [0], [1], [1], [1], [0], [0], [0], [1], [1], [0], [0],
  [0], [1], [1], [0], [0], [0], [0], [1], [1], [1], [0],
  [0], [1], [0], [1], [0], [0], [0], [1], [1], [0], [0],
  [0], [1], [0], [0], [0], [0], [0], [1], [1], [1], [0],
  [0], [0], [1], [1], [1], [0], [0], [1], [1], [0], [0],
  [0], [0], [1], [0], [1], [0], [0], [0], [1], [1], [0],
  [0], [0], [0], [1], [1], [0], [0], [1], [1], [0], [0],
  [0], [0], [0], [0], [1], [0], [0], [0], [1], [1], [0],
)

*Bilan :* 0 valuations satisfaisantes sur 16. Inconsistante et non valide.

=== Justification courte (complément)

Pour que la formule soit vraie, il faudrait $p=1$, $q=0$, $r=1$, $t=0$. Or, dans ce cas, $p => (t or q)$ vaut 0. Aucune valuation ne convient : la formule est inconsistante et non valide.

*Vérification.* La conclusion « non valide et consistante » figurant sur une nouvelle photo pour $F_4$ est incompatible avec l'énoncé imprimé. Le résultat ci-dessus confirme la conclusion de l'ancienne transcription. Les quatre raisonnements sont explicités à partir des formules imprimées.

== À retenir sur l'arbre binaire de décision

On peut choisir n'importe quelle variable, puis substituer successivement 0 et 1 à toutes ses occurrences. Le choix de $r$ dans la formule 2 est uniquement une optimisation : il apparaît quatre fois et constitue le conséquent de l'implication principale. Une branche se termine dès que la formule réduite vaut une constante. Cette méthode figure aux pages 18–20 et 42 du support officiel.
