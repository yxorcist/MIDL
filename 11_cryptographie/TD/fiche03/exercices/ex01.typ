// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 1 — Exponentiation modulaire rapide

Écrire l'exposant en binaire et calculer $r_0=a mod m$, puis $r_(j+1)=r_j^2 mod m$. Multiplier uniquement les restes correspondant aux bits égaux à 1, en réduisant à chaque étape.

== Question 1

$51 equiv 3$ modulo 8, $21=16+4+1$. Comme $3^2 equiv 1$, on obtient $51^21 equiv 3$ modulo 8.

== Question 2

$37=32+4+1$.

#table(columns: 7,align:center,[$j$],[0],[1],[2],[3],[4],[5],
[$174^(2^j) mod 187$],[174],[169],[137],[69],[86],[103])

$ 174^37 equiv 103 times 137 times 174 equiv 4 quad (mod 187). $

== Question 3

$231 equiv 58$ modulo 173 et $545=512+32+1$.

#table(columns: 11,align:center,[$j$],[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],
[$r_j$],[58],[77],[47],[133],[43],[119],[148],[106],[164],[81])

$ 231^545 equiv 81 times 119 times 58 equiv 99 quad (mod 173). $

== Question 4 — complément non visible sur les photos

L'énoncé imprimé demande $51447^6478 mod 3241$. Réduire la base, puis utiliser $6478=4096+2048+256+64+8+4+2$.

Le résultat est 494. Cette question est ajoutée par calcul indépendant ; elle ne constitue pas une correction de TD attestée.

== Autre méthode : divisions successives de l'exposant par 2

Pour $37$, on suit les exposants $37,18,9,4,2,1$. En remontant, modulo 187 :

$174^2 equiv 169, quad 174^4 equiv 137,$
$174^9 equiv 137^2 times 174 equiv 38,$
$174^18 equiv 38^2 equiv 135,$
$174^37 equiv 135^2 times 174 equiv 4.$

Le résultat intermédiaire 89 manuscrit est corrigé en 38. Attention : dans le tableau manuscrit de la question 3, le module ressemble à 1733, mais les premières valeurs (58, 77, 47, 133) correspondent à 173. De plus $545=512+32+1$, sans termes supplémentaires. Pour l'expression distincte $58^545$ modulo 1733, le résultat serait 442, et non 53. Le calcul de la question 3 ci-dessus conserve les données de l'énoncé relevées lors du lot précédent.
