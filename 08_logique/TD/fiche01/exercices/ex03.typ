// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 3 — Arbre binaire de décision

Une formule est consistante si au moins une valuation la rend vraie ; valide si toutes la rendent vraie ; inconsistante si aucune ne la rend vraie.

== Formule 1

$ F_1 = (q => (q => p)) $

Pour $q=0$, la formule vaut 1. Pour $q=1$, elle vaut $p$. Ainsi elle est consistante mais non valide : $q=1$, $p=0$ est un contre-exemple.

== Formule 2

$ F_2 = ((((p => r) and (q => r)) and (p or r)) => r) $

Si $r=1$, l'implication vaut 1. Si $r=0$, un antécédent vrai imposerait $p=1$ par $p or r$ et $p=0$ par $p => r$. Impossible. La formule est valide, donc consistante.

== Formule 3

$ F_3 = ((p and ((q => not p) and (q or r))) and (not r => q)) $

Si $p=0$, la formule est fausse. Si $p=1$, $q => not p$ impose $q=0$, puis $q or r$ impose $r=1$. Cette valuation satisfait aussi $not r => q$. Elle est donc consistante mais non valide.

== Formule 4

$ F_4 = (((p and not not not q) and r) and ((p => (t or q)) and not t)) $

Pour que la formule soit vraie, il faudrait $p=1$, $q=0$, $r=1$, $t=0$. Or, dans ce cas, $p => (t or q)$ vaut 0. Aucune valuation ne convient : la formule est inconsistante et non valide.

*Vérification.* La conclusion « non valide et consistante » figurant sur une nouvelle photo pour $F_4$ est incompatible avec l'énoncé imprimé. Le résultat ci-dessus confirme la conclusion de l'ancienne transcription. Les quatre raisonnements sont explicités à partir des formules imprimées.
