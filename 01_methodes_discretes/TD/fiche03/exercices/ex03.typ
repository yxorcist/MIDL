// Énoncé : TD03_ensembles-fonctions.pdf (L. Nourine).
// Questions 1 et 2 : solutions de l'étudiant, corrigées.
// Question 3 : correction de référence, exercice à refaire en révision.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 3

Soient $A,B,C$ trois ensembles inclus dans un univers $U$.

Pour montrer l'égalité de deux ensembles, on prend $x in U$ quelconque et on établit une équivalence entre leurs conditions d'appartenance. On ne suppose pas que ces conditions sont vraies.

== 1. Loi de De Morgan

$ overline(A union B) = overline(A) inter overline(B). $

Soit $x in U$. Par définition du complémentaire et de l'union :

$ &x in overline(A union B) \
  <=> &x in.not (A union B) \
  <=> &(x in.not A) "et" (x in.not B) \
  <=> &x in overline(A) inter overline(B). $

L'équivalence étant vraie pour tout $x in U$, les deux ensembles sont égaux.

== 2. Différence d'une union

$ (A union B) ∖ C = (A ∖ C) union (B ∖ C). $

Soit $x in U$. Par définition de la différence et par distributivité logique :

$ &x in (A union B) ∖ C \
  <=> &(x in A "ou" x in B) "et" x in.not C \
  <=> &(x in A "et" x in.not C) "ou" (x in B "et" x in.not C) \
  <=> &x in (A ∖ C) union (B ∖ C). $

D'où l'égalité.

== 3. Décomposition suivant $B$

$ A = (A inter B) union (A ∖ B). $

Si $x in A$, alors soit $x in B$ et $x in A inter B$, soit $x in.not B$ et $x in A ∖ B$. Réciproquement, chaque terme de la réunion est inclus dans $A$. D'où l'égalité.
