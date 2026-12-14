// Énoncé : TD03_ensembles-fonctions.pdf, L. Nourine, p. 1.
// Audit : les exposants des six correspondances ont été vérifiés
// sur le rendu du PDF officiel. Les quatre premières utilisent 2^y z.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 6

Pour chaque correspondance de $E$ vers $F$, déterminer si c'est une fonction ou une application et, dans ce dernier cas, si elle est injective, surjective ou bijective.

On prend $NN=\{0,1,2,dots\}$ et $NN^*=\{1,2,3,dots\}$.

Pour chaque entrée $x$, on cherche les images autorisées par la condition donnée :

- Plusieurs images : ce n'est pas une fonction.
- Au plus une image : c'est une fonction.
- Exactement une image pour tout $x in E$ : c'est une application.

== 1. $NN -> NN$

$f(x)=y$ s'il existe $z in NN$ tel que $x=2^y z$, sinon indéfinie.

Pour $x=0$, choisir $z=0$ donne

$ 0=2^y times 0 quad "pour tout" y in NN. $

L'entrée $0$ admet donc plusieurs images.

*Ce n'est ni une fonction ni une application.*

== 2. $NN -> NN$

$f(x)=y$ s'il existe $z$ impair tel que $x=2^y z$, sinon indéfinie.

Si $x=0$, il n'existe aucun $z$ impair tel que $0=2^y z$. L'image de $0$ est indéfinie.

Si $x>0$, on divise successivement $x$ par $2$ jusqu'à obtenir un entier impair. Cela donne une décomposition $x=2^y z$.

Elle est unique : si $2^y z=2^(y') z'$ avec $z,z'$ impairs et $y<y'$, alors $z=2^(y'-y)z'$ serait pair, contradiction. Le cas $y>y'$ est symétrique. Ainsi $y=y'$ et $z=z'$.

Par exemple, $12=2^2 times 3$, donc $f(12)=2$.

*C'est une fonction, mais pas une application* puisque $f(0)$ est indéfinie.

== 3. $NN^* -> NN$

$f(x)=y$ s'il existe $z$ impair tel que $x=2^y z$, sinon indéfinie.

D'après le cas 2, tout entier strictement positif possède exactement une image $y$. L'entrée $0$ est désormais exclue.

- Application : existence et unicité de $y$.
- Surjective : pour tout $y in NN$, $f(2^y)=y$.
- Non injective : $f(1)=f(3)=0$.

== 4. $NN^* -> NN times (2NN+1)$

$f(x)=(y,z)$ si $x=2^y z$ avec $z$ impair, sinon indéfinie.

La décomposition du cas 2 fournit une unique image $(y,z)$ pour chaque $x in NN^*$.

Chaque couple $(y,z)$ de l'ensemble d'arrivée correspond à un unique entier $x=2^y z$.

*C'est une application bijective*, d'inverse $(y,z) -> 2^y z$.

== 5. $NN^* -> NN$

$f(x)=y$ si $2^y <= x <= 2^(y+1)$, sinon indéfinie.

Pour $x=2$ :

$ 2^0 <= 2 <= 2^1 quad "et" quad 2^1 <= 2 <= 2^2. $

Deux images sont possibles : $y=0$ et $y=1$.

*Ce n'est ni une fonction ni une application.*

== 6. $NN^* -> NN$

$f(x)=y$ si $2^y <= x < 2^(y+1)$, sinon indéfinie.

Les intervalles $[2^y,2^(y+1)[$ sont disjoints et couvrent les entiers strictement positifs. Pour chaque $x in NN^*$, il existe exactement un $y$ satisfaisant la condition.

- Application : existence et unicité de $y$.
- Surjective : pour tout $y in NN$, $f(2^y)=y$.
- Non injective : $f(2)=f(3)=1$.

== Bilan

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  table.header([Cas], [Classification]),
  [1], [Ni fonction ni application],
  [2], [Fonction, pas application],
  [3], [Application surjective, non injective],
  [4], [Application bijective],
  [5], [Ni fonction ni application],
  [6], [Application surjective, non injective],
)
