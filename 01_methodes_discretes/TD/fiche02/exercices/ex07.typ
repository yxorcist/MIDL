// Correction simplifiée à partir de la preuve travaillée avec l'étudiant.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 7

Soit $M$ l'ensemble des mots sur l'alphabet $\{0,1\}$ et
$E = {m in M | m " contient un nombre pair de 1"}$.

== Construction inductive

On définit $E_C$ par :

- *Base :* $epsilon in E_C$, où $epsilon$ est le mot vide.
- *Règles :* pour tout $m in E_C$ :
  - R1 : $m 0 in E_C$ ;
  - R2 : $0 m in E_C$ ;
  - R3 : $1 m 1 in E_C$.

== Validité : $E_C subset.eq E$

Le mot vide contient zéro $1$, donc un nombre pair de $1$.
Supposons que $m in E_C$ contienne un nombre pair de $1$.

R1 et R2 ne changent pas ce nombre ; R3 l'augmente de deux.
Par induction structurelle, $E_C subset.eq E$.

== Complétude : $E subset.eq E_C$

Par récurrence forte sur la longueur du mot.

*Initialisation :* $epsilon in E_C$ par définition.

*Hérédité :* soit $m in E$ de longueur $n > 0$. Supposons que tout mot de $E$ de longueur strictement inférieure à $n$ appartienne à $E_C$.

- Si $m = u 0$, on retire le dernier $0$ (R1).
- Sinon, si $m = 0 u$, on retire le premier $0$ (R2).
- Sinon, $m = 1 u 1$ : on retire les deux $1$ extrêmes (R3). Un seul $1$ est impossible puisque leur nombre est pair.

Dans les trois cas, $u in E$ et $abs(u) < n$.
Par hypothèse de récurrence, $u in E_C$. La règle correspondante donne $m in E_C$.

Donc $E subset.eq E_C$.

Par double inclusion, $E_C = E$.
