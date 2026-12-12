// Correction concise conforme à la copie manuscrite et à l'énoncé officiel.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 13 — Évaluation d'expressions arithmétiques

Soit $E$ l'ensemble défini inductivement par :

- *Base :* pour tout $n in NN$, $n in E$.
- *Règles :* pour tous $E_1,E_2 in E$, $(E_1+E_2) in E$ et $(E_1 times E_2) in E$.

== Définition inductive de $f : E -> NN$

*Base.* Pour tout $n in NN$,

$
f(n)=n.
$

*Induction.* Pour tous $E_1,E_2 in E$,

$
f((E_1+E_2)) &= f(E_1)+f(E_2) \
f((E_1 times E_2)) &= f(E_1) times f(E_2).
$

Les parenthèses de la construction permettent d'identifier les sous-expressions. L'évaluation est récursive ; l'addition et la multiplication préservent $NN$.

*Exemple :* $f(((2+3) times 4)) = (2+3) times 4 = 20$.
