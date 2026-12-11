// source-note: TD3 imprimé 2026–2027, page 2, exercice 5. Réalisation recoupée avec la photographie du tableau du 7 décembre 2026 ; questions 2–3 justifiées indépendamment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 5

On reprend la signature de l'exercice 1 et la formule :

$ F = (forall y exists z (R(y,g(z,a)) or S(x,y)) and exists y ("="(g(x,a),y) => not S(y,z))) $

== Question 1

Pour simplifier, choisissons un domaine à un seul élément : $D = {0}$.

#table(columns: (auto, 1fr), align: center,
[*Symbole*], [*Interprétation dans* $M$],
[$a$], [$0$],
[$f$], [$f^M(0)=0$],
[$g$], [$g^M(0,0)=0$],
[$R$], [$R^M(0,0)=1$],
[$S$], [$S^M(0,0)=0$],
[$"="$], [Égalité usuelle sur $D$],
)

Sous forme d'ensembles de couples, comme au tableau :

$ R^M = {(0,0)}, quad S^M = emptyset. $

La relation d'égalité est $ {(0,0)} $. La fonction $f$, même absente de la formule, doit être interprétée puisqu'elle appartient à la signature.

C'est une réalisation de la signature : tous les symboles sont interprétés et les fonctions prennent leurs valeurs dans $D$.

== Question 2

Oui, $M$ est un modèle de $F$. La justification qui suit complète la construction visible au tableau.

Comme le domaine contient uniquement $0$, toutes les variables, libres ou liées, prennent nécessairement la valeur $0$. Les quantificateurs universels et existentiels portent donc sur ce seul élément.

La première partie de $F$ vaut :

$ R^M(0,g^M(0,0)) or S^M(0,0) = 1 or 0 = 1 $

La seconde partie vaut :

$ (g^M(0,0)=0) => not S^M(0,0) $

soit $1 => not 0$, donc $1$.

Ainsi, les deux parties de la conjonction sont vraies : $M models F$.

== Question 3

Complément de correction (non visible sur les deux nouvelles photos) : non, $F$ n'est pas valide (ce n'est pas une tautologie).

Construisons une réalisation $M'$ identique à $M$, sauf que $R^(M')(0,0)=0$.

La première partie de $F$ vaut alors $0 or 0 = 0$. La conjonction entière est donc fausse, indépendamment de la seconde partie.

$ M' ⊭ F $

Ce contre-modèle suffit à montrer que $F$ n'est pas valide. En revanche, $F$ est satisfaisable, comme le montre la réalisation de la question 1.

== À retenir

- Réalisation : choisir un domaine non vide et interpréter les symboles.
- Modèle de $F$ : réalisation dans laquelle $F$ est vraie (ici, pour toute affectation des variables libres).
- Contre-modèle : une réalisation et, si nécessaire, une affectation des variables libres rendant $F$ fausse.
- Validité : vérité dans toutes les réalisations et pour toutes les affectations.

Un domaine à un seul élément est souvent suffisant pour construire des exemples simples, mais pas lorsque la formule impose plusieurs éléments distincts.
