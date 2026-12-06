// source-note: TD3 imprimé 2026–2027, page 3.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 9

Il faut construire un modèle commun aux trois formules :

$ F_1 = forall x R(x,x) $

$ F_2 = forall x forall y ((R(x,y) and R(y,x)) => E(x,y)) $

$ F_3 = forall x forall y forall z ((R(x,y) and R(y,z)) => R(x,z)) $

Choisissons le domaine $D={0}$ et définissons :

$ R^M(0,0)=1, quad E^M(0,0)=1 $

Comme toutes les variables quantifiées prennent nécessairement la valeur 0, on peut vérifier directement les trois formules.

#table(columns: (auto,1fr,auto), align: center,
[*Formule*], [*Évaluation*], [*Valeur*],
[$F_1$], [$R^M(0,0)$], [1],
[$F_2$], [$(1 and 1) => 1$], [1],
[$F_3$], [$(1 and 1) => 1$], [1],
)

La même réalisation satisfait les trois formules : c'est un modèle commun. L'énoncé ne demande pas de démontrer l'unicité de ce modèle.
