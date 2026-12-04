// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Logique propositionnelle — Notes de cours

Sources : trois pages manuscrites du 25 novembre 2026, recoupées avec le support officiel de Jean Mailfert, pages 3 à 12 et annexes 36–37. Les pages manuscrites ne couvrent que le début du chapitre.

== Propositions atomiques et composées

Une proposition atomique est une phrase à laquelle on peut attribuer une valeur de vérité. Les formules propositionnelles combinent des propositions à l'aide de connecteurs logiques : négation, conjonction, disjonction, implication et équivalence.

$ (A <=> B) equiv ((A => B) and (B => A)) $

== Syntaxe des formules propositionnelles

Soit $P = {p_1, p_2, dots, p_n}$ l'ensemble des variables atomiques, et $cal(F)$ l'ensemble des formules.

- Base : $P subset.eq cal(F)$.
- Négation : si $F in cal(F)$, alors $not F in cal(F)$.
- Connecteurs binaires : si $F,G in cal(F)$, alors $(F and G)$, $(F or G)$, $(F => G)$ et $(F <=> G)$ appartiennent à $cal(F)$.
- Arrêt : toute formule est obtenue à partir de la base par un nombre fini d'applications de ces règles.

La règle de disjonction, omise ou peu lisible dans la copie, est confirmée par le support officiel.

== Arbre de décomposition syntaxique

Chaque sous-arbre correspond à une sous-formule. Exemple des notes et du support officiel :

$ F = ((((p and q) => r) and (p => q)) => (p => r)) $

```text
IMP
├─ AND
│  ├─ IMP
│  │  ├─ AND(p, q)
│  │  └─ r
│  └─ IMP(p, q)
└─ IMP(p, r)
```

== Sémantique du calcul propositionnel

Une valuation $v : P -> {0, 1}$ attribue une valeur de vérité à chaque variable. Son extension $overline(v)$ calcule récursivement la valeur de toute formule.

#table(columns: 7, align: center,
[$p$],[$q$],[$p and q$],[$p or q$],[$p => q$],[$p <=> q$],[$not p$],
[1],[1],[1],[1],[1],[1],[0],
[1],[0],[0],[1],[0],[0],[0],
[0],[1],[0],[1],[1],[0],[1],
[0],[0],[0],[0],[1],[1],[1],
)

Pour la formule de l'exemple, avec $v(p)=v(q)=1$ et $v(r)=0$, le sous-terme $(p and q) => r$ vaut 0, tandis que $p => q$ vaut 1. L'antécédent de l'implication principale vaut donc 0 et son conséquent vaut 0. Ainsi $overline(v)(F)=1$.

Autre exemple des notes :

$ G = (((p_1 or p_2) and p_3) => p_4) $

Avec $v(p_1)=0$, $v(p_2)=1$, $v(p_3)=v(p_4)=0$, on obtient $overline(v)(G)=1$.

*Périmètre.* Les formes normales et la logique des prédicats ne sont pas développées dans ces photographies. Le support officiel reste disponible dans le Drive.
