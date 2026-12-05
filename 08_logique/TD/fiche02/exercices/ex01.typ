// source-note: TD2 exercice 1, sujet et correction du 25 novembre 2026 ; résolution manuscrite du 5 décembre 2026.
// Les développements par distributivité et les formes simplifiées sont distingués.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 1 — Formes normales

== Définitions et méthode

Un *littéral* est une variable atomique ou sa négation ($p$, $not p$).

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  *FNC :* conjonction de disjonctions de littéraux (clauses).
  $ (p or q) and (not r or s) $

  *FND :* disjonction de conjonctions de littéraux (termes).
  $ (p and q) or (not r and s) $
]

Contraintes : seuls $and$, $or$ et $not$ sont autorisés comme connecteurs ; la négation porte uniquement sur une variable atomique ; les groupes doivent avoir la structure uniforme requise.

Un groupe peut contenir un seul littéral et une formule peut contenir un seul groupe. Ainsi, $not p or q$ est à la fois une FNC (une clause) et une FND (deux termes d'un littéral). Toute conjonction pure ou disjonction pure de littéraux appartient aux deux catégories.

En revanche, $p and (q or r)$ est uniquement une FNC ; sa traduction $(p and q) or (p and r)$ est uniquement une FND. Toute formule propositionnelle admet une FNC et une FND équivalentes, mais n'est pas nécessairement elle-même sous ces deux formes. Les parenthèses seules ne changent pas la classification.

== Règles à retenir

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  *1. Éliminer les implications et biconditionnels.*
  $ A => B equiv not A or B $
  $ A <=> B equiv (not A or B) and (not B or A) $

  *2. Ramener les négations aux variables (De Morgan).*
  $ not (A and B) equiv not A or not B $
  $ not (A or B) equiv not A and not B $
  $ not not A equiv A $

  *3. Distribuer si nécessaire.*
  Vers FNC :
  $ A or (B and C) equiv (A or B) and (A or C) $
  Vers FND :
  $ A and (B or C) equiv (A and B) or (A and C) $
]

*Simplifications utiles (facultatives).*

$ A or not A equiv top quad A and not A equiv bot $
$ A or top equiv top quad A and bot equiv bot $
$ A or A equiv A quad A and A equiv A $
$ A or (A and B) equiv A quad A and (A or B) equiv A $

Les connecteurs $and$ et $or$ sont associatifs et commutatifs. On peut donc écrire $A or B or C$ sans parenthèses intermédiaires. La grammaire sous-jacente reste binaire.

== Question 1

$ F_1 = (p => q) equiv not p or q. $

*FNC et FND :* $not p or q$.

== Question 2

$ F_2 = ((p and q) => r) $
$ quad equiv not (p and q) or r $
$ quad equiv not p or not q or r. $

*FNC et FND :* $not p or not q or r$.

== Question 3

$ F_3 = ((p => q) => (p => (p or r))) $
$ quad equiv ((not p or q) => (not p or p or r)) $
$ quad equiv not (not p or q) or not p or p or r $
$ quad equiv (p and not q) or not p or p or r. $

*FND :* $(p and not q) or not p or p or r$.

*FNC par distributivité.* On prend $A=(not p or p or r)$ et on distribue cette expression entière sur $p and not q$ :

$ F_3 equiv (p or not p or p or r) $
$ quad and (not q or not p or p or r). $

*Raccourci.* Puisque $not p or p equiv top$, la formule est une tautologie. Une forme plus courte, à la fois FNC et FND, est $p or not p$.

== Question 4

$ F_4 = not (p => (q => r)) or (r => q) $
$ quad equiv not (p => (not q or r)) or (not r or q) $
$ quad equiv not (not p or not q or r) or (not r or q) $
$ quad equiv (p and q and not r) or not r or q. $

*FND :* $(p and q and not r) or not r or q$.

*FNC par distributivité.* Posons $A=(not r or q)$. On distribue tout le groupe $A$ sur chacun des trois facteurs de la conjonction.

$ A or (B and C and D) $
$ quad equiv (A or B) and (A or C) and (A or D). $

D'où :

$ F_4 equiv (p or not r or q) $
$ quad and (q or not r or q) $
$ quad and (not r or not r or q). $

Cette FNC est correcte sans simplification supplémentaire. On peut supprimer le doublon $not r$ de la dernière clause.

*Raccourci par absorption.* Le terme $(p and q and not r)$ est absorbé par $q$, donc $F_4 equiv not r or q$, qui est à la fois FNC et FND.

== Erreurs à éviter

- Ne pas réintroduire de négation devant un groupe pour uniformiser les connecteurs : $not (r and not q)$ n'est ni une FNC ni une FND, même si elle est équivalente à $not r or q$.
- En distribuant, prendre tout le groupe extérieur, pas seulement son premier littéral.
- Une forme normale n'a pas besoin d'être minimale. La distributivité est systématique ; la simplification est un raccourci facultatif.
