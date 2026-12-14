// Énoncé : TD03_ensembles-fonctions.pdf (L. Nourine).
// Question (i) : preuve revue avec l'étudiant.
// Questions (ii) à (vi) : correction de référence conservée et simplifiée.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 7

Soient $f:E -> F$ et $g:F -> G$ deux applications.

$ (g compose f)(x)=g(f(x)). $

== (i) Composition d'injections

Supposons $f$ et $g$ injectives. Soient $x,y in E$ tels que $(g compose f)(x)=(g compose f)(y)$.

$ g(f(x))=g(f(y))
  ==> f(x)=f(y)
  ==> x=y. $

La première implication vient de l'injectivité de $g$, la seconde de celle de $f$.

Donc $g compose f$ est injective.

== (ii) Composition de surjections

Supposons $f$ et $g$ surjectives. Soit $z in G$.

Par surjectivité de $g$, il existe $y in F$ tel que $g(y)=z$.

Par surjectivité de $f$, il existe $x in E$ tel que $f(x)=y$.

$ (g compose f)(x)=g(f(x))=g(y)=z. $

Donc tout élément de $G$ possède un antécédent dans $E$ : $g compose f$ est surjective.

== (iii) Composition de bijections

Si $f$ et $g$ sont bijectives, elles sont injectives et surjectives.

D'après (i) et (ii), $g compose f$ est injective et surjective, donc bijective.

== (iv) Contre-exemple

$ E=\{a\}, quad F=\{a,b\}, quad G=\{c\}. $

On définit $f(a)=a$ et $g(a)=g(b)=c$.

- $f$ n'est pas surjective : $b$ n'a pas d'antécédent.
- $g$ n'est pas injective : $g(a)=g(b)$ alors que $a!=b$.
- $g compose f$ est bijective : elle associe $a$ à $c$ entre deux singletons.

== (v) Cardinalité et bijection

On suppose désormais $E$ et $F$ finis. La notation $|E|$ désigne le nombre d'éléments de $E$.

Si $f$ est bijective, chaque élément de $F$ possède exactement un antécédent dans $E$. Les éléments de $E$ et de $F$ sont donc en correspondance un à un.

Ainsi, $|E|=|F|$.

== (vi) Ensembles finis de même cardinal

Supposons $|E|=|F|=n$.

- Si $f$ est injective, ses $n$ images sont distinctes. Elles occupent donc les $n$ éléments de $F$ : $f$ est surjective.
- Si $f$ est surjective, ses $n$ entrées doivent couvrir les $n$ éléments de $F$. Deux entrées distinctes ne peuvent pas partager une image, sinon au plus $n-1$ éléments seraient atteints. Donc $f$ est injective.

Dans les deux cas, $f$ est bijective. Réciproquement, toute bijection est injective et surjective.

$ f "bijective" <=> f "injective" <=> f "surjective". $
