// source-note: TD3 imprimé 2026–2027, page 1. Correction élaborée lors de la préparation du TD, recoupée avec les notes manuscrites du 7 décembre 2026.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 1

== Signature et énoncé

La signature du sujet est $Sigma = {{R,S,"="},{f,g},{a}}$.

#table(columns: (1fr, 1fr, 1fr), align: center,
[*Symboles*], [*Catégorie*], [*Arité*],
[$R,S,"="$], [Prédicats (relations)], [2],
[$f$], [Fonction], [1],
[$g$], [Fonction], [2],
[$a$], [Constante], [0],
)

L'arité est le nombre d'arguments d'un symbole. La signature précise les symboles autorisés, leurs catégories et leurs arités, sans encore leur attribuer une interprétation.

La formule du sujet est :

$ F = (forall y exists z (R(y,g(z,a)) or S(x,y)) and exists y ("="(g(x,a),y) => not S(y,z))) $

Le symbole d'égalité est employé en notation préfixe : $ "="(g(x,a),y) $ se lit $g(x,a)=y$.

== Question 1

Oui, $F$ est une formule bien formée de la logique des prédicats.

- Les variables $x,y,z$ et la constante $a$ sont des termes.
- Les expressions $g(z,a)$ et $g(x,a)$ sont des termes : $g$ reçoit bien deux arguments.
- Les prédicats $R$, $S$ et le symbole d'égalité reçoivent chacun deux termes.
- Les connecteurs $or$, $and$, $=>$ et $not$ s'appliquent à des formules.
- Les quantificateurs $forall$ et $exists$ lient les occurrences de leurs variables dans leur portée.

Une variable non quantifiée peut apparaître dans une formule : elle est alors libre. Cela ne rend pas la formule mal formée.

Attention : « bien formée » concerne la syntaxe ; « valide » concerne la vérité dans toutes les interprétations et affectations.

== Question 2

*Termes de* $F$ :

$ {x,y,z,a,g(z,a),g(x,a)} $

Une variable, une constante ou une fonction appliquée à des termes est un terme. Un terme désigne un objet, pas une valeur de vérité.

*Formules atomiques de* $F$ :

$ R(y,g(z,a)), quad S(x,y) $

$ "="(g(x,a),y), quad S(y,z) $

Une formule atomique est un prédicat appliqué à des termes, sans connecteur logique ni quantificateur. Par exemple, $not S(y,z)$ n'est pas atomique, mais $S(y,z)$ l'est. La présence d'une fonction à l'intérieur des arguments n'empêche pas une formule d'être atomique.

Sur un domaine $D$, une fonction d'arité $n$ est interprétée par une application $D^n -> D$ ; un prédicat d'arité $n$ peut être représenté par une application $D^n -> {0,1}$.

== Question 3

La conjonction principale sépare deux sous-formules :

$ F_1 = forall y exists z (R(y,g(z,a)) or S(x,y)) $

$ F_2 = exists y ("="(g(x,a),y) => not S(y,z)) $

#table(columns: (auto, 1fr, 1fr), align: center,
[*Variable*], [*Dans* $F_1$], [*Dans* $F_2$],
[$x$], [Libre], [Libre],
[$y$], [Liée], [Liée],
[$z$], [Liée], [Libre],
)

Dans $F$ :

- Variables ayant une occurrence libre : $ {x,z} $.
- Variables ayant une occurrence liée : $ {y,z} $.

La portée d'un quantificateur est locale à la sous-formule qu'il quantifie. Ainsi, $z$ est liée dans $g(z,a)$, mais libre dans $S(y,z)$. Les deux quantificateurs sur $y$ ont des portées distinctes.

== Question 4

Il faut renommer les occurrences liées sans changer les occurrences libres ni la signification de la formule.

- Dans $F_1$, remplacer le quantificateur $exists z$ par $exists t$ et son occurrence liée dans $g(z,a)$ par $t$.
- Dans $F_2$, remplacer le quantificateur $exists y$ par $exists u$ et ses occurrences liées par $u$.
- Ne pas modifier le $z$ libre de $S(y,z)$, ni les occurrences libres de $x$.

On obtient :

$ F' = (forall y exists t (R(y,g(t,a)) or S(x,y)) and exists u ("="(g(x,a),u) => not S(u,z))) $

Les variables libres sont toujours $ {x,z} $. Les variables liées sont désormais $ {y,t,u} $ ; chacune est quantifiée une seule fois et aucune n'a d'occurrence libre. Les deux conditions demandées sont satisfaites.

Le choix des nouveaux noms $t$ et $u$ est arbitraire, à condition qu'ils n'entrent pas en conflit avec les variables existantes.

== Variante de renommage dans le TD manuscrit

Le choix des noms est arbitraire. Avec trois noms frais $u,v,w$, la formule devient :

$ F'=(forall u exists v (R(u,g(v,a)) or S(x,u)) and exists w ("="(g(x,a),w) => not S(w,z))) $

Les occurrences libres de $x,z$ sont inchangées. L'arbre syntaxique a pour racine une conjonction ; à gauche se trouvent les quantificateurs universel et existentiel, puis une disjonction ; à droite, le quantificateur existentiel puis une implication. Attention : les quantificateurs ne portent que sur leurs sous-arbres respectifs.
