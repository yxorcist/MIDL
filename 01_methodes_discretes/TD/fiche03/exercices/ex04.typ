// Énoncé : TD03_ensembles-fonctions.pdf (L. Nourine).
// Correction révisée d'après les réponses de l'étudiant.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 4

== 1. Fonction et application

Selon la convention du cours :

- *Fonction* de $E$ vers $F$ : chaque élément de $E$ possède au plus une image dans $F$.
- *Application* de $E$ vers $F$ : chaque élément de $E$ possède exactement une image dans $F$.

Une fonction est donc une application si son domaine de définition est égal à $E$.

Exemple : $f(x)=1/x$ est une fonction de $RR$ vers $RR$, mais pas une application puisque $f(0)$ n'est pas définie. De $RR^*$ vers $RR$, c'est une application.

Deux antécédents distincts peuvent avoir la même image. Par exemple, pour $f(x)=x^2$, on a $f(-2)=f(2)=4$. C'est une application de $RR$ vers $RR$, non injective.

== 2. Hachage modulo 7

$ "Hash": \{1,dots,n\} arrow \{0,dots,6\} $

$ "Hash"(x)=x mod 7 $

Pour tout $x in \{1,dots,n\}$, le reste de sa division euclidienne par $7$ existe, est unique et appartient à $\{0,dots,6\}$.

Hash est donc une fonction, et même une application.

== 3. Fonctions de $\{0,1\}$ vers $\{0,1\}$

Un couple $(x,y)$ dans le graphe de $f$ signifie $f(x)=y$. Il représente une entrée et sa sortie, et non deux paramètres.

Pour chacune des deux entrées, $0$ et $1$, trois choix sont possibles : aucune image, l'image $0$ ou l'image $1$.

#table(
  columns: (1fr, 1fr, 2fr, 1.4fr),
  inset: 6pt,
  align: center,
  table.header([$f(0)$], [$f(1)$], [Graphe], [Type]),
  [—], [—], [$emptyset$], [Fonction],
  [$0$], [—], [$\{(0,0)\}$], [Fonction],
  [$1$], [—], [$\{(0,1)\}$], [Fonction],
  [—], [$0$], [$\{(1,0)\}$], [Fonction],
  [—], [$1$], [$\{(1,1)\}$], [Fonction],
  [$0$], [$0$], [$\{(0,0),(1,0)\}$], [Application],
  [$0$], [$1$], [$\{(0,0),(1,1)\}$], [Application],
  [$1$], [$0$], [$\{(0,1),(1,0)\}$], [Application],
  [$1$], [$1$], [$\{(0,1),(1,1)\}$], [Application],
)

Le tiret indique une image non définie.

Il y a $3^2=9$ fonctions, dont $2^2=4$ applications : celles pour lesquelles $f(0)$ et $f(1)$ sont toutes deux définies.
