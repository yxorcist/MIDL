// source-note: TD2 imprimé 2026–2027 et correction manuscrite ; tableaux reconstruits d'après les démonstrations du 6 décembre 2026.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 4 — Méthode des tableaux

== Principe : recherche d'un contre-modèle

Pour démontrer $Delta ⊢ F$ par tableaux, placer verticalement toutes les hypothèses de $Delta$ et la négation $not F$. On cherche une valuation qui les rend toutes vraies simultanément.

- Une branche verticale représente une conjonction : toutes les formules de la branche doivent être vraies.
- Une bifurcation représente une disjonction : au moins une des deux alternatives doit être vraie (elles ne sont pas exclusives).
- Chaque branche hérite de toutes les formules de ses ancêtres.
- Une branche se ferme dès qu'elle contient une formule et sa négation, par exemple $p$ et $not p$. On note ×.
- Une branche ouverte complètement décomposée (saturée) fournit un contre-modèle.

== Règles de décomposition

#table(columns: (auto, 1fr, 1fr), align: center,
[*Type*], [*Formule*], [*Décomposition*],
[$alpha$], [$A and B$], [$A$, puis $B$ sur la même branche],
[$alpha$], [$not (A or B)$], [$not A$, puis $not B$],
[$alpha$], [$not (A => B)$], [$A$, puis $not B$],
[$beta$], [$A or B$], [$A$ ou $B$ : deux branches],
[$beta$], [$not (A and B)$], [$not A$ ou $not B$],
[$beta$], [$A => B$], [$not A$ ou $B$],
)

La double négation $not not A$ donne $A$ sur la même branche. Les règles se retrouvent par les équivalences usuelles (De Morgan et élimination de l'implication) : inutile de les apprendre isolément.

*Algorithme :* développer récursivement les formules non traitées de chaque branche ouverte. Privilégier les règles $alpha$ avant les règles $beta$ pour éviter les répétitions. Fermer immédiatement les branches contradictoires. L'ordre des décompositions n'est pas imposé.

Une fois la branche saturée, un littéral répété ne pose aucun problème. Chaque variable doit avoir une polarité cohérente : $p$ impose $v(p)=1$, $not p$ impose $v(p)=0$. Une variable qui n'apparaît dans aucun littéral de la branche reste libre : $k$ variables libres donnent $2^k$ valuations sur cette branche.

#block(stroke: 0.7pt, inset: 9pt, radius: 3pt)[
  *Toutes les branches fermées* : aucun contre-modèle, donc $Delta ⊢ F$.

  *Au moins une branche ouverte saturée* : un contre-modèle existe, donc $Delta ⊬ F$.

  $Delta ⊢ F$ exprime la déductibilité formelle ; $Delta models F$ exprime la conséquence sémantique. En logique propositionnelle classique, les tableaux sont corrects et complets : les deux relations coïncident.
]

Dans les arbres ci-dessous, × indique une branche fermée et ○ une branche ouverte saturée.

== 1. Modus ponens

$ {p, p => q} ⊢ q $

On ajoute $not q$, puis on développe $p => q$ en $not p or q$ (règle $beta$).

```text
             p
           p → q
             ¬q
            /  \
          ¬p    q
           ×    ×
         p,¬p  q,¬q
```

Toutes les branches sont fermées. La déduction est valide.

== 2. Modus tollens

$ {not q, p => q} ⊢ not p $

On ajoute $not not p$, qui se simplifie en $p$. Attention : $p$ est ici la négation de la conclusion recherchée, et non le résultat de la preuve.

```text
             ¬q
           p → q
             ¬¬p
              p
             / \
           ¬p   q
            ×   ×
          p,¬p q,¬q
```

Toutes les branches sont fermées. La déduction est valide. Sous les hypothèses, $p$ et $q$ valent 0.

== 3. Résolution

$ {p or r, not p or q} ⊢ (q or r) $

La négation de la conclusion est $not (q or r) equiv (not q and not r)$. Développer cette formule $alpha$ en premier.

```text
            p ∨ r
           ¬p ∨ q
           ¬q ∧ ¬r
              ¬q
              ¬r
             /  \
            p    r
           / \   × (r,¬r)
         ¬p   q
          ×   ×
        p,¬p q,¬q
```

Toutes les branches sont fermées. La déduction est valide.

== 4. Raisonnement non valide

$ {p, p => q, not q => r} ⊢ r " ?" $

Attention : $not q => r equiv not not q or r equiv q or r$.

```text
               p
             p → q
             ¬q → r
               ¬r
              /  \
            ¬p    q
             ×   / \
          (p,¬p) q   r
                 ○   × (r,¬r)
```

La branche ouverte contient $p, q, q, not r$. Le doublon $q$ est sans effet. On obtient le contre-modèle :

$ v(p)=1, quad v(q)=1, quad v(r)=0 $

#table(columns: (1fr, auto), align: center,
[*Formule*], [*Valeur*],
[$p$], [1],
[$p => q$], [1],
[$not q => r$], [1],
[$r$], [0],
)

Toutes les hypothèses sont vraies et la conclusion est fausse. Donc $ {p, p => q, not q => r} ⊬ r $.

== 5. Transitivité de l'implication

$ {p => q, q => r} ⊢ (p => r) $

La négation de la conclusion est $not (p => r) equiv (p and not r)$. Développer cette formule $alpha$ avant les implications.

```text
             p → q
             q → r
             p ∧ ¬r
                p
               ¬r
              /  \
            ¬p    q
             ×   / \
          (p,¬p) ¬q  r
                  ×  ×
                q,¬q r,¬r
```

Toutes les branches sont fermées. La déduction est valide.

== 6. Trois disjonctions

$ {(p or q) or r, (not p or q) or r, not q or r} ⊢ r $

On ajoute $not r$. On commence par $not q or r$, puis $(not p or q) or r$. Chaque alternative $r$ doit apparaître dans l'arbre, même si elle se ferme immédiatement.

```text
             (p ∨ q) ∨ r
            (¬p ∨ q) ∨ r
                ¬q ∨ r
                   ¬r
                  /  \
                ¬q    r ×
               /  \
           ¬p ∨ q   r ×
             / \
           ¬p   q ×
           / \
        p ∨ q  r ×
         / \
        p   q
        ×   ×
```

Les trois branches $r$ se ferment par $not r$. La première branche $q$ se ferme par $not q$. Les deux dernières branches se ferment respectivement par $not p$ et $not q$.

Toutes les branches sont fermées. La déduction est valide.

== Bilan

#table(columns: 6, align: center,
[1], [2], [3], [4], [5], [6],
[Valide], [Valide], [Valide], [Non valide], [Valide], [Valide],
)

*À retenir pour l'examen :* il ne faut pas chercher à déterminer la valeur de chaque variable lorsque toutes les branches sont fermées. La fermeture suffit pour conclure à la validité. En revanche, en présence d'une branche ouverte saturée, lire les valeurs des littéraux pour construire un contre-modèle.
