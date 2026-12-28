// source-note: Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 04
// source-confidence: medium; énoncé reconstitué
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 2 — Tableau propositionnel et forme normale disjonctive

== 1. Validité
La formule lue sur la photo est
$ F=((p=>r) and (q<=>s) and (r<=>q) and p)=>s. $
Construisons le tableau de $not F$ : la branche initiale contient $p=>r$, $q<=>s$, $r<=>q$, $p$, $not s$. Les équivalences comprennent les implications $r=>q$ et $q=>s$.

- Développer $p=>r$ : branche $not p$ fermée par $p$ ; branche $r$.
- Sur la branche $r$, développer $r=>q$ : branche $not r$ fermée par $r$ ; branche $q$.
- Sur la branche $q$, développer $q=>s$ : branche $not q$ fermée par $q$ ; branche $s$ fermée par $not s$.

Le tableau est fermé, donc $F$ est valide.

== 2. Forme normale disjonctive
$ G=(p<=>q) and (p=>r). $
Or
$ p<=>q equiv (not p and not q) or (p and q), $
$ p=>r equiv not p or r. $
En distribuant la conjonction sur la disjonction et en simplifiant les termes contradictoires ou redondants,
$ G equiv (not p and not q) or (p and q and r). $
C'est une forme normale disjonctive. La forme développée avant simplification comportait notamment $(not p and not q and r)$, déjà inclus dans $(not p and not q)$.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Notes manuscrites 11.57.42 ; énoncé reconstitué à partir de la correction, page 04. La preuve par tableau est équivalente à celle des notes, mais n'utilise que les implications nécessaires pour fermer les branches.
]
