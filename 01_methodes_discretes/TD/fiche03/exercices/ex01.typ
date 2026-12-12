// Énoncé officiel TD03 ; correction revue avec l'étudiant.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 1

== 1. Appartenance et inclusion

- *a)* $x in \{x\}$ : vrai, par définition du singleton.
- *b)* $\{x\} subset.eq \{x\}$ : vrai, tout ensemble est inclus dans lui-même.
- *c)* $\{x\} in \{x\}$ : faux, car il faudrait $\{x\}=x$, ce qui est impossible en théorie usuelle des ensembles (axiome de fondation).
- *d)* $\{x\} in \{\{x\}\}$ : vrai, le seul élément du singleton extérieur est $\{x\}$.
- *e)* $emptyset subset.eq \{x\}$ : vrai. Aucun élément de $emptyset$ ne peut contredire l'inclusion (vérité par vacuité).
- *f)* $emptyset in \{x\}$ : faux en général ; vrai si et seulement si $x=emptyset$.

L'ensemble vide est inclus dans tout ensemble, mais n'appartient pas nécessairement à celui-ci.

== 2. Répétitions

Oui, $E=\{1,2,3,1,4\}=\{1,2,3,4\}$.

Les répétitions dans l'écriture d'un ensemble ne changent pas ses éléments. L'ordre est également sans importance. Ici, $abs(E)=4$.

== 3. Compréhension et complémentaire

Oui, $F=\{x in E mid P(x)\}$ est un ensemble : c'est le sous-ensemble de $E$ formé des éléments satisfaisant $P$ (axiome de séparation).

Soit $A=\{x in NN mid exists y in NN, x=2 times y\}$, l'ensemble des naturels pairs.

Son complémentaire dans $NN$ est

$
NN ∖ A &= \{x in NN mid not (exists y in NN, x=2 times y)\} \
       &= \{x in NN mid forall y in NN, x != 2 times y\}.
$

C'est l'ensemble des naturels impairs.
