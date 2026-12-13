// Correction révisée d'après les solutions travaillées et vérifiées.
// Les schémas sont vectoriels, intégrés au fichier Typst.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 12 — Arbres binaires étiquetés

Soit $Sigma = \{a,b\}$. On définit l'ensemble des arbres binaires $"AB"$ :

- Base : $emptyset in "AB"$.
- Induction : si $T_1,T_2 in "AB"$ et $x in Sigma$, alors $(T_1,x,T_2) in "AB"$.

Dans $(T_1,x,T_2)$, $x$ est l'étiquette de la racine, $T_1$ le sous-arbre gauche et $T_2$ le sous-arbre droit.

Un nœud peut avoir zéro, un ou deux enfants. Une feuille est un nœud sans enfant : $(emptyset,x,emptyset)$. L'arbre vide n'est pas un nœud.

== Question 1 — Arbres à un, deux et trois nœuds

Les étiquettes $x,y,z in Sigma$ sont choisies indépendamment.

#grid(
  columns: (1fr, 2fr),
  gutter: 8pt,
  align(center)[*Un nœud* \ #image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"100\" height=\"104\" viewBox=\"0 0 100 104\"><g stroke=\"#475569\" stroke-width=\"1.5\"></g><circle cx=\"50\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"50\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text></svg>"), width: 32mm)],
  align(center)[*Deux nœuds* \ #image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"200\" height=\"104\" viewBox=\"0 0 200 104\"><g stroke=\"#475569\" stroke-width=\"1.5\"><line x1=\"50\" y1=\"16\" x2=\"30\" y2=\"50\"/><line x1=\"150\" y1=\"16\" x2=\"170\" y2=\"50\"/></g><circle cx=\"50\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"50\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"30\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"30\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"150\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"150\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"170\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"170\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text></svg>"), width: 64mm)],
)
#align(center)[*Trois nœuds* \ #image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"500\" height=\"104\" viewBox=\"0 0 500 104\"><g stroke=\"#475569\" stroke-width=\"1.5\"><line x1=\"50\" y1=\"16\" x2=\"30\" y2=\"50\"/><line x1=\"30\" y1=\"50\" x2=\"10\" y2=\"84\"/><line x1=\"150\" y1=\"16\" x2=\"130\" y2=\"50\"/><line x1=\"130\" y1=\"50\" x2=\"150\" y2=\"84\"/><line x1=\"250\" y1=\"16\" x2=\"230\" y2=\"50\"/><line x1=\"250\" y1=\"16\" x2=\"270\" y2=\"50\"/><line x1=\"350\" y1=\"16\" x2=\"370\" y2=\"50\"/><line x1=\"370\" y1=\"50\" x2=\"350\" y2=\"84\"/><line x1=\"450\" y1=\"16\" x2=\"470\" y2=\"50\"/><line x1=\"470\" y1=\"50\" x2=\"490\" y2=\"84\"/></g><circle cx=\"50\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"50\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"30\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"30\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"10\" cy=\"84\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"10\" y=\"88\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">z</text><circle cx=\"150\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"150\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"130\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"130\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"150\" cy=\"84\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"150\" y=\"88\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">z</text><circle cx=\"250\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"250\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"230\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"230\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"270\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"270\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">z</text><circle cx=\"350\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"350\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"370\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"370\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"350\" cy=\"84\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"350\" y=\"88\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">z</text><circle cx=\"450\" cy=\"16\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"450\" y=\"20\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">x</text><circle cx=\"470\" cy=\"50\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"470\" y=\"54\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">y</text><circle cx=\"490\" cy=\"84\" r=\"11\" fill=\"#ffffff\" stroke=\"#334155\" stroke-width=\"1.2\"/><text x=\"490\" y=\"88\" text-anchor=\"middle\" font-family=\"DejaVu Sans\" font-size=\"12\" fill=\"#172033\">z</text></svg>"), width: 150mm)]

Il y a respectivement $1$, $2$ et $5$ formes, soit $2$, $8$ et $40$ arbres étiquetés.

== Question 2 — Nœuds à deux enfants et feuilles

Pour $T in "AB"$ non vide, montrer que $b(T)=f(T)-1$, où :

- $b(T)$ compte les nœuds ayant deux sous-arbres non vides ;
- $f(T)$ compte les feuilles.

La condition $T_1 != emptyset$ et $T_2 != emptyset$ sert à sélectionner les nœuds comptés par $b$, et non à restreindre les arbres $T$.

#align(center)[#image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"390\" height=\"178\" viewBox=\"0 0 390 178\"><g stroke=\"#475569\" stroke-width=\"1.5\"><line x1=\"190\" y1=\"15\" x2=\"100\" y2=\"52\"/><line x1=\"190\" y1=\"15\" x2=\"290\" y2=\"52\"/><line x1=\"100\" y1=\"52\" x2=\"100\" y2=\"89\"/><line x1=\"100\" y1=\"89\" x2=\"50\" y2=\"126\"/><line x1=\"100\" y1=\"89\" x2=\"150\" y2=\"126\"/><line x1=\"50\" y1=\"126\" x2=\"25\" y2=\"163\"/><line x1=\"50\" y1=\"126\" x2=\"75\" y2=\"163\"/><line x1=\"150\" y1=\"126\" x2=\"150\" y2=\"163\"/><line x1=\"290\" y1=\"52\" x2=\"240\" y2=\"89\"/><line x1=\"290\" y1=\"52\" x2=\"340\" y2=\"89\"/><line x1=\"240\" y1=\"89\" x2=\"240\" y2=\"126\"/><line x1=\"340\" y1=\"89\" x2=\"315\" y2=\"126\"/><line x1=\"340\" y1=\"89\" x2=\"365\" y2=\"126\"/></g><circle cx=\"190\" cy=\"15\" r=\"11\" fill=\"#16a34a\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"100\" cy=\"52\" r=\"11\" fill=\"#929292\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"100\" cy=\"89\" r=\"11\" fill=\"#16a34a\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"50\" cy=\"126\" r=\"11\" fill=\"#16a34a\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"150\" cy=\"126\" r=\"11\" fill=\"#929292\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"25\" cy=\"163\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"75\" cy=\"163\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"150\" cy=\"163\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"290\" cy=\"52\" r=\"11\" fill=\"#16a34a\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"240\" cy=\"89\" r=\"11\" fill=\"#929292\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"340\" cy=\"89\" r=\"11\" fill=\"#16a34a\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"240\" cy=\"126\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"315\" cy=\"126\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/><circle cx=\"365\" cy=\"126\" r=\"11\" fill=\"#3b82f6\" stroke=\"#334155\" stroke-width=\"1.2\"/></svg>"), width: 108mm)]
#align(center)[
  #text(fill: rgb("#16a34a"))[●] $b(T)=5$ #h(8pt)
  #text(fill: rgb("#3b82f6"))[●] $f(T)=6$ #h(8pt)
  #text(fill: rgb("#929292"))[●] 3 nœuds à un enfant
]

*Base.* Si $T=(emptyset,x,emptyset)$, alors $b(T)=0=f(T)-1$ car $f(T)=1$.

*Hérédité.* Soit $T=(T_1,x,T_2)$ non réduit à une feuille. On suppose la propriété vraie pour ses sous-arbres non vides.

- Un seul sous-arbre est non vide, disons $T_1$ sans perte de généralité. La racine ne compte ni dans $b(T)$ ni dans $f(T)$ :

  $ b(T)=b(T_1)=f(T_1)-1=f(T)-1. $

- Les deux sous-arbres sont non vides. La racine compte dans $b(T)$ :

  $ b(T)&=b(T_1)+b(T_2)+1 \
        &=f(T_1)-1+f(T_2)-1+1 \
        &=f(T_1)+f(T_2)-1=f(T)-1. $

Par induction structurelle, la propriété est vraie pour tout arbre non vide.

== Question 3 — Définitions inductives

Pour un arbre non vide $T=(T_1,x,T_2)$ :

*Nombre total de nœuds :*

$ s(T)=cases(
  0 & "si" T=emptyset,
  s(T_1)+s(T_2)+1 & "sinon".
) $

*Nombre de feuilles :*

$ f(T)=cases(
  0 & "si" T=emptyset,
  1 & "si" T=(emptyset,x,emptyset),
  f(T_1)+f(T_2) & "sinon".
) $

*Hauteur :* nombre de nœuds du plus long chemin de la racine à une feuille.

$ h(T)=cases(
  0 & "si" T=emptyset,
  1+max(h(T_1),h(T_2)) & "sinon".
) $

Dans le schéma de la question 2, $s(T)=14$, $f(T)=6$ et $h(T)=5$.

== Question 4 — Majoration du nombre de nœuds

Montrer que $s(T) <= 2^(h(T))-1$.

*Base.* Pour $T=emptyset$ :

$ s(emptyset)=0=2^0-1=2^(h(emptyset))-1. $

*Hérédité.* Soit $T=(T_1,x,T_2)$. Supposons que, pour $i=1,2$,

$ s(T_i) <= 2^(h(T_i))-1. $

Alors

$ s(T)&=s(T_1)+s(T_2)+1 \
      &<=2^(h(T_1))+2^(h(T_2))-1. $

Posons $H=h(T)=1+max(h(T_1),h(T_2))$. On a donc $h(T_1) <= H-1$ et $h(T_2) <= H-1$.

$ s(T)&<=2^(H-1)+2^(H-1)-1 \
      &=2 times 2^(H-1)-1 \
      &=2^H-1=2^(h(T))-1. $

La propriété est vraie par induction structurelle.
