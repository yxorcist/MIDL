// source-note: TD2 imprimé 2026–2027 et quatre pages manuscrites photographiées le 25 novembre 2026.
// source-verification: calculs vérifiés par équivalences et tableaux ; compléments distingués des notes.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 4 — Méthode des tableaux

// Les questions 1, 2, 3, 5 et 6 sont complétées d'après le sujet imprimé.
// La question 4 reprend la correction manuscrite, vérifiée.

== Rappel des règles du sujet

Pour vérifier $Delta models F$, construire un tableau à partir des hypothèses de $Delta$ et de $not F$.

#table(columns: (1fr, 1fr, 1fr), align: center,
[*Type*], [*Formule*], [*Décomposition*],
[$alpha$], [$A and B$], [$A, B$],
[$alpha$], [$not (A or B)$], [$not A, not B$],
[$alpha$], [$not (A => B)$], [$A, not B$],
[$beta$], [$A or B$], [$A " ou " B$],
[$beta$], [$not (A and B)$], [$not A " ou " not B$],
[$beta$], [$A => B$], [$not A " ou " B$],
)

Une règle $alpha$ ajoute les deux éléments à la même branche. Une règle $beta$ crée deux branches alternatives. Une branche se ferme lorsqu'elle contient une formule et sa négation. Si toutes les branches ferment, la conséquence est valide ; une branche ouverte saturée fournit un contre-modèle. La notation du sujet utilise le symbole de déduction ; ici la validité sémantique est testée par les tableaux.

== 1. Modus ponens

$ {p, p => q} models q $

Départ : $p, (not p or q), not q$.
- Branche $not p$ : fermée par $p$.
- Branche $q$ : fermée par $not q$.

Valide.

== 2. Modus tollens

$ {not q, p => q} models not p $

Départ : $not q, (not p or q), p$ (double négation).
- Branche $not p$ : fermée par $p$.
- Branche $q$ : fermée par $not q$.

Valide.

== 3. Résolution

$ {p or r, not p or q} models (q or r) $

Départ : $p or r, not p or q, not q, not r$.
- Branche $r$ : fermée par $not r$.
- Branche $p$ : développer $not p or q$. La branche $not p$ ferme avec $p$ ; la branche $q$ ferme avec $not q$.

Valide.

== 4. Raisonnement non valide (correction manuscrite)

$ {p, p => q, not q => r} " entraîne-t-il " r ? $

Attention : $not q => r$ équivaut à $q or r$, et non à $not q or r$.

Départ : $p, (not p or q), (q or r), not r$.

```text
p, ¬p ∨ q, q ∨ r, ¬r
├─ ¬p                    × (p, ¬p)
└─ q
   ├─ q                  ouverte : p, q, ¬r
   └─ r                  × (r, ¬r)
```

La branche ouverte fournit le contre-modèle $v(p)=1$, $v(q)=1$, $v(r)=0$. Les hypothèses valent toutes 1, mais $r$ vaut 0.

Non valide.

== 5. Transitivité de l'implication

$ {p => q, q => r} models (p => r) $

Départ : $not p or q, not q or r, p, not r$.
- Branche $not p$ : fermée par $p$.
- Branche $q$ : développer $not q or r$. La branche $not q$ ferme avec $q$ ; la branche $r$ ferme avec $not r$.

Valide.

== 6. Trois disjonctions

$ {(p or q) or r, (not p or q) or r, not q or r} models r $

Départ : les trois hypothèses et $not r$. Pour chacune des trois disjonctions, la branche choisissant $r$ ferme avec $not r$.

Il reste donc la branche contenant $p or q$, $not p or q$, $not q$, $not r$.
- Développer $p or q$ : la branche $q$ ferme avec $not q$.
- Sur la branche $p$, développer $not p or q$ : $not p$ ferme avec $p$, et $q$ ferme avec $not q$.

Toutes les branches sont fermées. Valide.

== Bilan

#table(columns: 6, align: center,
[1], [2], [3], [4], [5], [6],
[Valide], [Valide], [Valide], [Non valide], [Valide], [Valide],
)
