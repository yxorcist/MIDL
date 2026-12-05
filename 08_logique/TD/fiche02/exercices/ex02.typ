// source-confidence: high; énoncé complet confirmé par le sujet imprimé du 25 novembre 2026.
// source-note: photo 9.06.00 PM (4).jpeg, fin de page (début de l'exercice 2).
// source-note: photo 9.06.00 PM (5).jpeg : table de vérité, contre-modèle et second ensemble d'hypothèses.
// source-update: questions 3–5 ajoutées ; question 4 résolue à partir du sujet imprimé.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 2 — Conséquence logique et contre-modèles

== Définition

Une conclusion $F$ est une *conséquence logique* d'un ensemble d'hypothèses $Delta$ si, dans toute interprétation qui rend vraies *toutes* les hypothèses, $F$ est également vraie.

On note cette relation de conséquence :

$
Delta models F.
$

Pour réfuter une conséquence logique, il suffit de donner *un contre-modèle* : une interprétation satisfaisant toutes les hypothèses, mais rendant la conclusion fausse.

== Méthode principale — Table de vérité par élimination

$Delta$ est l'ensemble des contraintes à satisfaire simultanément : pour un ensemble fini, $ {H_1, dots, H_n} models F $ revient à vérifier que $ (H_1 and dots and H_n) => F $ est une tautologie.

- Énumérer les valuations.
- Appliquer les hypothèses une par une. Dès qu'une hypothèse vaut 0, barrer la ligne : inutile de calculer les colonnes suivantes.
- Vérifier la conclusion uniquement sur les lignes restantes. Une conclusion fausse sur une seule de ces lignes fournit un contre-modèle.

Commencer par les hypothèses les plus simples, notamment les variables atomiques déjà imposées. C'est un filtrage successif des valuations, avec arrêt anticipé des calculs inutiles. Si aucune ligne ne reste, les hypothèses sont inconsistantes et la conséquence est vraie par vacuité.

== 1. Est-ce que deux implications réciproques impliquent une disjonction ?

Les notes fixent

$
Delta = {p => q, q => p}.
$

On cherche à savoir si les hypothèses entraînent $p or q$.

#table(
 columns: 5,
 align: center,
 [$p$], [$q$], [$p => q$], [$q => p$], [$p or q$],
 [1], [1], [1], [1], [1],
 [1], [0], [0], [1], [1],
 [0], [1], [1], [0], [1],
 [0], [0], [1], [1], [0],
)

Dans la dernière ligne, $p=0$ et $q=0$. Les deux hypothèses valent $1$ et la conclusion vaut $0$.

Donc

$
Delta " n'entraîne pas " (p or q).
$

La correction indique : *le raisonnement n'est pas valide*. L'interprétation $p=0$, $q=0$ en est le contre-exemple.

*Remarque.* Les hypothèses affirment $p <=> q$ ; elles peuvent être satisfaites aussi bien lorsque $p$ et $q$ sont simultanément vrais que lorsqu'ils sont simultanément faux.

== 2. Autre ensemble d'hypothèses

La photographie montre :

$
Delta_2 = {p, (p => q), (not q or r)}.
$

Elle remarque que

$
not q or r equiv q => r.
$

Le même ensemble peut donc s'écrire

$
Delta_2 = {p, p => q, q => r}.
$

*Déduction.* Le sujet imprimé demande bien de conclure $r$ ; la conséquence est valide :

1. On dispose de $p$.
2. Avec $p => q$, on obtient $q$ (modus ponens).
3. Avec $q => r$, on obtient $r$ (modus ponens).

Ainsi les hypothèses *entraînent* $r$.

=== Table de vérité par élimination (méthode de la résolution personnelle)

On applique successivement $p$, $p => q$, puis $not q or r$. Un tiret indique un calcul inutile, car la ligne est déjà exclue.

#table(
 columns: 7,
 align: center,
 inset: 4pt,
 [$p$], [$q$], [$r$], [$p => q$], [$not q or r$], [Conclusion $r$], [État],
 [1], [1], [1], [1], [1], [1], [*Compatible*],
 [1], [1], [0], [1], [0], [–], [Exclue],
 [1], [0], [1], [0], [–], [–], [Exclue],
 [1], [0], [0], [0], [–], [–], [Exclue],
 [0], [1], [1], [–], [–], [–], [Exclue],
 [0], [1], [0], [–], [–], [–], [Exclue],
 [0], [0], [1], [–], [–], [–], [Exclue],
 [0], [0], [0], [–], [–], [–], [Exclue],
)

Nombre de valuations restantes : 8 au départ, 4 après $p$, 2 après $p => q$, puis 1 après $not q or r$.

La seule valuation compatible est $(p,q,r)=(1,1,1)$. La conclusion vaut 1 : $Delta_2 models r$.

== 2 (suite). Tableau de la conséquence

La nouvelle copie utilise aussi la méthode des tableaux. On ajoute la négation de la conclusion :

$ p, (not p or q), (not q or r), not r. $

La disjonction $not p or q$ produit deux branches :
- $not p$ : fermée par $p$.
- $q$ : développer $not q or r$. La branche $not q$ ferme avec $q$, la branche $r$ ferme avec $not r$.

Toutes les branches sont fermées : la conséquence est valide.

== 3. Loi de De Morgan

$ {not (p and q)} models (not p or not q) $

#table(columns: 5, align: center,
[$p$],[$q$],[$p and q$],[$not (p and q)$],[$not p or not q$],
[0],[0],[0],[1],[1],
[0],[1],[0],[1],[1],
[1],[0],[0],[1],[1],
[1],[1],[1],[0],[0],
)

Les deux dernières colonnes coïncident. Le raisonnement est valide.

== 4. Implication imbriquée (complément déduit du sujet)

$ {p => (q => r)} models ((p and q) => r) $

En éliminant les implications, les deux formules sont équivalentes à $not p or not q or r$. La conséquence est donc valide.

== 5. Conséquence avec quatre hypothèses

$ Delta = {p => q, p or r, q => (p or r), q and not r} $

On veut montrer $Delta models p$.

La dernière hypothèse impose $q=1$ et $r=0$. Comme $p or r=1$, on obtient $p=1$. Les deux autres hypothèses ne sont pas nécessaires à cette déduction.

La copie propose également un tableau : ajouter $not p$ aux hypothèses. La disjonction $p or r$ se décompose en deux branches ; $p$ contredit $not p$, tandis que $r$ contredit $not r$, obtenu par la dernière hypothèse. Toutes les branches ferment.

Le raisonnement est valide. La valuation $p=q=1$, $r=0$ satisfait les hypothèses, donc elles ne sont pas contradictoires.
