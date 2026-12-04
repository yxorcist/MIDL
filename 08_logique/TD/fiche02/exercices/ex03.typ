// source-note: TD2 imprimé 2026–2027 et quatre pages manuscrites photographiées le 25 novembre 2026.
// source-verification: calculs vérifiés par équivalences et tableaux ; compléments distingués des notes.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 3 — Tautologies

== 1. Première formule (complément à partir du sujet)

$ F = ((p => q) => (p => (p or r))) $

La formule $p => (p or r)$ équivaut à $not p or p or r$, donc vaut toujours 1. Une implication dont le conséquent est toujours vrai est valide. Ainsi $F$ est une tautologie (cf. exercice 1, question 3).

== 2. Deuxième formule

$ G = ((((p or not q) and (q => r)) and q) => (p and r)) $

*Raisonnement par hypothèse.* Si l'antécédent vaut 1, alors $q=1$. Comme $p or not q$ vaut 1, on obtient $p=1$. Puis $q => r$ impose $r=1$. Le conséquent vaut donc 1. Si l'antécédent vaut 0, l'implication vaut également 1.

*Méthode des tableaux (reconstruction vérifiée de la copie).* Pour montrer la validité, on part de $not G$ et on cherche une valuation qui la satisfait. La règle de la négation de l'implication, puis les règles de conjonction, donnent :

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
