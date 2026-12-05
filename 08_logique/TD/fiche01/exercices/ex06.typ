// source-note: TD1 2026–2027, exercice 6 ; correction manuscrite du 25 novembre 2026.
// Synthèse du 5 décembre : règles de traduction et preuve commune.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 6 — Complétude fonctionnelle

Objectif : remplacer les connecteurs interdits par des expressions équivalentes utilisant uniquement les connecteurs autorisés. Soient $A$ et $B$ deux formules quelconques.

== Question 1 — Avec $and$ et $not$

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  $ A or B equiv not (not A and not B) $
  $ A => B equiv not (A and not B) $
  $ A <=> B equiv not (A and not B) and not (B and not A) $
]

*Justification.* De Morgan pour la disjonction ; $A => B equiv not A or B$ (exercice 5), puis De Morgan pour l'implication ; $(A => B) and (B => A)$ pour l'équivalence.

== Question 2 — Avec $or$ et $not$

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  $ A and B equiv not (not A or not B) $
  $ A => B equiv not A or B $
  $ A <=> B equiv not (not (not A or B) or not (not B or A)) $
]

*Justification.* De Morgan pour la conjonction ; exercice 5 pour l'implication. Pour l'équivalence, on traduit $(A => B) and (B => A)$ avec les deux règles précédentes.

== Question 3 — Avec $=>$

La correction manuscrite utilise la constante fausse $bot = 0$. Avec cette constante, les traductions sont :

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  $ not A equiv (A => bot) $
  $ A or B equiv ((A => bot) => B) $
  $ A and B equiv ((A => (B => bot)) => bot) $
  $ A <=> B equiv (((A => B) => ((B => A) => bot)) => bot) $
]

*Justification.* On utilise $A => bot equiv not A$, puis $A or B equiv (not A => B)$, $A and B equiv not (A => not B)$ et $A <=> B equiv (A => B) and (B => A)$.

*Attention :* sans $bot$, l'affirmation de la question 3 est fausse. Lorsque toutes les variables valent 1, toute formule utilisant uniquement $=>$ vaut 1 (par induction : les atomes valent 1 et $1 => 1=1$). Or $not p$ vaut 0 sous cette valuation. L'implication seule ne permet donc pas d'exprimer la négation.

== Preuve générale — Commune aux trois questions

*Base.* On conserve les variables atomiques.

*Hérédité.* Supposons que les sous-formules possèdent déjà des traductions équivalentes n'utilisant que les connecteurs autorisés. On conserve les connecteurs autorisés et on applique les règles encadrées aux autres. Le résultat reste équivalent à la formule initiale et n'utilise aucun connecteur interdit.

*Conclusion.* Par induction structurelle, toute formule peut être traduite ainsi (pour la question 3, avec $bot$ autorisé).

Les règles de traduction peuvent également être justifiées par des tables de vérité. Il suffit de les établir une fois, puis d'appliquer cette preuve commune : traduction récursive de l'arbre syntaxique, des sous-formules vers la racine.

== Constantes (si elles figurent dans la grammaire)

$top$ est toujours vraie ; $bot$ est toujours fausse. Si nécessaire, pour une variable $p$ :

- Avec $and, not$ : $bot equiv p and not p$ ; $top equiv not (p and not p)$.
- Avec $or, not$ : $top equiv p or not p$ ; $bot equiv not (p or not p)$.
- Avec $=>$ et $bot$ : $top equiv (bot => bot)$.
