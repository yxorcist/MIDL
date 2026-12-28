// source-note: TD3 imprimé 2026–2027, page 3.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 8

La signature contient deux prédicats binaires $R$ et $E$. Il faut donner un modèle pour chaque formule.

On choisit dans les trois cas le domaine $D={0}$. Il suffit donc de préciser la valeur des deux prédicats sur le seul couple $(0,0)$.

== Question 1

$ forall x exists y R(x,y) $

Choisissons $R^M(0,0)=1$ et $E^M(0,0)=0$.

Pour le seul élément $x=0$, choisir $y=0$. La formule est vraie.

== Question 2

$ forall x forall y forall z ((R(x,y) and R(y,z)) => R(x,z)) $

Choisissons $R^M(0,0)=1$ et $E^M(0,0)=0$.

Pour la seule affectation possible, l'implication vaut :

$ (1 and 1) => 1 $

Elle est vraie. La formule est donc satisfaite.

== Question 3

$ forall x forall y ((R(x,y) and (R(x,y) => E(x,y))) => not E(x,y)) $

Choisissons $R^M(0,0)=1$ et $E^M(0,0)=0$.

La formule se ramène, pour la seule affectation possible, à :

$ (1 and (1 => 0)) => not 0 $

soit $0 => 1$, qui vaut 1.

On obtient donc un modèle. Les mêmes choix conviennent en fait aux trois questions, même si le sujet autorise des modèles différents.


== Autres modèles proposés dans la correction manuscrite

Lot 11.57.42, page 03.

- Pour la question 1, choisir $D={1,2,3,4}$ et $R={(1,2),(2,3),(3,4),(4,1)}$, avec $E=emptyset$. Le graphe orienté est le cycle $1 arrow.r 2 arrow.r 3 arrow.r 4 arrow.r 1$. Chaque sommet a un successeur.
- Pour la question 2, le modèle à une boucle convient. Autre modèle sur $D={1,2,3,4}$ : $R={(1,4),(1,3),(4,3),(2,2)}$. Le seul chemin de longueur deux entre sommets distincts est $1 arrow.r 4 arrow.r 3$, compensé par l'arc $1 arrow.r 3$ ; la boucle respecte également la transitivité.
- Pour la question 3, choisir $R=emptyset$ ou $E=emptyset$ : l'antécédent vaut toujours faux si $R$ est vide, et le conséquent vaut toujours vrai si $E$ est vide.

