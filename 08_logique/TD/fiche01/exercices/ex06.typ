// source-confidence: high
// source-note: photo 9.06.00 PM (2).jpeg, exercice 6 ; rappels des connecteurs à droite de la copie.
// source-verification: transformations vérifiées par les lois de De Morgan et les équivalences propositionnelles.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 6 — Construire les formules avec négation et conjonction

== 1. Grammaire de base

La note veut montrer que les connecteurs *négation* et *conjonction* suffisent pour exprimer les autres connecteurs.

Soit $V$ l'ensemble des variables propositionnelles. L'ensemble $cal(F)$ des formules est engendré par :

- *Base* : toute variable de $V$ est une formule.
- *Négation* : si $F in cal(F)$, alors $not F in cal(F)$.
- *Conjonction* : si $F,G in cal(F)$, alors $(F and G) in cal(F)$.

On peut alors exprimer les autres connecteurs par des *formules logiquement équivalentes* construites uniquement avec ces deux connecteurs.

== 2. Disjonction, implication, équivalence

*Disjonction*, par De Morgan :

$
F or G equiv not (not F and not G).
$

*Implication* :

$
F => G equiv not F or G equiv not (F and not G).
$

*Équivalence* :

$
F <=> G equiv (F => G) and (G => F).
$

En n'utilisant que les connecteurs primitifs, cela donne

$
F <=> G equiv
not (F and not G) and not (G and not F).
$

La copie note également une construction via l'implication dans chaque sens : il s'agit du même résultat.

== 3. Précision sur la construction

Les formes à droite sont des *formules équivalentes*, pas des égalités syntaxiques : la formule d'origine peut encore comporter des connecteurs qui ne font pas partie de la grammaire choisie.

La propriété se propage par induction sur la construction de n'importe quelle formule : on remplace chaque occurrence de disjonction, d'implication et d'équivalence par sa définition en négations et conjonctions.

*Conclusion :* négation et conjonction forment une base fonctionnellement complète pour la logique propositionnelle classique.


== 4. Avec disjonction et négation (question 2)

Les identités de De Morgan et de l'implication donnent :

$ F and G equiv not (not F or not G) $

$ F => G equiv not F or G $

$ F <=> G equiv not (F or G) or not (not F or not G) $

Ces remplacements, appliqués inductivement, ne laissent que les connecteurs disjonction et négation.

== 5. Avec implication (question 3)

La copie du 25 novembre introduit explicitement le symbole $0$ (faux).

$ not F equiv (F => 0) $

$ F or G equiv ((F => 0) => G) $

$ F and G equiv ((F => (G => 0)) => 0) $

L'équivalence s'obtient en combinant les deux implications de sens opposés avec la construction de la conjonction ci-dessus.

*Vérification et réserve sur l'énoncé.* Le sujet imprimé indique uniquement le connecteur implication. Si aucune constante 0 n'est autorisée, la propriété est fausse : une formule ne contenant que des variables et des implications vaut toujours 1 lorsque toutes ses variables valent 1, ce qui exclut par exemple toute formule équivalente à $not p$. La construction manuscrite est correcte en autorisant la constante 0. Les expressions simplifiées ci-dessus sont des compléments vérifiés.
