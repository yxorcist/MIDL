// source-note: TD2 imprimé 2026–2027 et quatre pages manuscrites photographiées le 25 novembre 2026.
// source-verification: calculs vérifiés par équivalences et tableaux ; compléments distingués des notes.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 3 — Tautologies

== 1. Première formule — Simplification

$ F = ((p => q) => (p => (p or r))) $

On élimine les implications puis on simplifie :

$ F &equiv (not p or q) => (not p or p or r) \\
&equiv not (not p or q) or top \\
&equiv top. $

En effet, $not p or p equiv top$ et $top or r equiv top$.

*Conclusion.* $F$ est une tautologie : $overline(v)(F)=1$ pour toute valuation $v$.

Attention : $top$ est une formule constante ; la valuation prolongée $overline(v)$ renvoie le nombre 1, et non le symbole $top$.

== 2. Deuxième formule

$ G = ((((p or not q) and (q => r)) and q) => (p and r)) $

=== Méthode principale — Propagation des contraintes

On élimine l'implication interne, puis on distingue l'antécédent et le conséquent :

$ A = ((p or not q) and (not q or r)) and q $
$ B = p and r $
$ G equiv A => B. $

Soit $v$ une valuation quelconque.

#table(
  columns: (1fr, 1fr),
  inset: 5pt,
  [*Hypothèse ou contrainte*], [*Déduction*],
  [$overline(v)(A)=1$], [Les trois facteurs de $A$ valent 1.],
  [$v(q)=1$], [$overline(v)(not q)=0$.],
  [$overline(v)(p or not q)=1$], [$v(p)=1$],
  [$overline(v)(not q or r)=1$], [$v(r)=1$],
  [$v(p)=v(r)=1$], [$overline(v)(B)=1$],
)

Ainsi, si $overline(v)(A)=1$, le conséquent vaut nécessairement 1. Si $overline(v)(A)=0$, l'implication vaut automatiquement 1.

*Conclusion.* $G equiv top$ : $G$ est une tautologie.

*Erreur à éviter.* Ne pas supposer directement $p=q=r=1$ : ces valeurs doivent être déduites de l'hypothèse $overline(v)(A)=1$. Cette méthode évite de développer toute la formule.

=== Méthode complémentaire — Tableau sémantique

Pour montrer la validité, on part de $not G$ et on cherche une valuation qui la satisfait. La règle de la négation de l'implication, puis les règles de conjonction, donnent :

$ (p or not q), (not q or r), q, (not p or not r). $

#block[
```text
p ∨ ¬q, ¬q ∨ r, q, ¬p ∨ ¬r
├─ ¬q                           × (q, ¬q)
└─ p
   ├─ ¬p                        × (p, ¬p)
   └─ ¬r
      ├─ ¬q                     × (q, ¬q)
      └─ r                      × (r, ¬r)
```
]

Toutes les branches sont fermées. La négation de $G$ est inconsistante, donc $G$ est une tautologie.
