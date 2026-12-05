// source-note: TD1 2026–2027, page 2, exercice 6 (énoncé imprimé vérifié) ; correction manuscrite du 25 novembre 2026.
// Réorganisation du 5 décembre 2026 : une section par question, preuve par traduction récursive.
// La question 3 est distinguée de sa version avec constante fausse, utilisée dans la correction manuscrite.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 6 — Complétude fonctionnelle

== Question 1 — Conjonction et négation

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $and$ et $not$.

*Idée.* On ne cherche pas à montrer que les formules utilisant $and$ et $not$ sont bien formées : cela découle de la grammaire. On cherche à éliminer tous les autres connecteurs sans changer la valeur de vérité, quelle que soit la valuation.

=== Règles de remplacement

Soient $A$ et $B$ deux formules quelconques.

- Disjonction (loi de De Morgan) :
  $ A or B equiv not (not A and not B). $
- Implication (exercice 5, puis loi de De Morgan) :
  $ A => B equiv not A or B equiv not (A and not B). $
- Équivalence :
  $ A <=> B equiv (A => B) and (B => A) $
  $ quad equiv not (A and not B) and not (B and not A). $

On peut aussi vérifier chaque règle par une table de vérité. Les seules valeurs possibles de $overline(v)(A)$ et $overline(v)(B)$ sont 0 et 1.

#table(
  columns: (auto, auto, 1fr, 1fr, 1fr, 1fr),
  inset: 4pt,
  align: center,
  [$A$], [$B$], [$A or B$], [$not (not A and not B)$], [$A => B$], [$not (A and not B)$],
  [1], [1], [1], [1], [1], [1],
  [1], [0], [1], [1], [0], [0],
  [0], [1], [1], [1], [1], [1],
  [0], [0], [0], [0], [1], [1],
)

=== Généralisation par induction structurelle

On démontre que toute formule $F$ admet une formule équivalente ne contenant que les connecteurs $and$ et $not$.

*Base.* Si $F=p$, elle ne contient aucun connecteur interdit. On conserve $p$.

*Hérédité.* Supposons que les sous-formules $A$ et $B$ admettent déjà des traductions équivalentes $A'$ et $B'$, n'utilisant que $and$ et $not$.

- Si $F=not A$, on prend $not A'$.
- Si $F=(A and B)$, on prend $(A' and B')$.
- Si $F=(A or B)$, on prend $not (not A' and not B')$.
- Si $F=(A => B)$, on prend $not (A' and not B')$.
- Si $F=(A <=> B)$, on prend $not (A' and not B') and not (B' and not A')$.

Dans chaque cas, les règles de remplacement préservent l'équivalence logique et le résultat ne contient que les connecteurs autorisés.

*Conclusion.* Par induction structurelle, le théorème est démontré pour toute formule.

*Exemple de traduction.*
$ (p or q) => r equiv not (not (not p and not q) and not r). $

L'analogie informatique est une transpilation récursive de l'arbre syntaxique : on traduit les sous-arbres, puis leur connecteur parent. Une traduction sur un exemple seul ne constitue pas une preuve générale.

== Question 2 — Disjonction et négation

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $or$ et $not$.

=== Règles de remplacement

- Conjonction (De Morgan) :
  $ A and B equiv not (not A or not B). $
- Implication (exercice 5) :
  $ A => B equiv not A or B. $
- Équivalence : les deux variables doivent avoir la même valeur de vérité.
  $ A <=> B equiv (A and B) or (not A and not B) $
  $ quad equiv not (not A or not B) or not (A or B). $

=== Démonstration générale

*Base.* Une variable atomique est conservée.

*Hérédité.* Supposons les sous-formules déjà traduites avec $or$ et $not$. On conserve les connecteurs $or$ et $not$ ; pour $and$, $=>$ et $<=>$, on applique les règles ci-dessus aux sous-formules traduites. Dans tous les cas, la formule obtenue est équivalente à la formule initiale et n'utilise que $or$ et $not$.

*Conclusion.* Par induction structurelle, toute formule admet une traduction équivalente en disjonctions et négations.

== Question 3 — Implication seule

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $=>$.

=== Cas de l'énoncé littéral : sans constante fausse

L'affirmation est fausse si seules les variables atomiques et l'implication sont autorisées.

On fixe une valuation $v$ qui donne 1 à toutes les variables. Montrons par induction structurelle que toute formule construite uniquement avec l'implication vaut 1.

*Base.* $overline(v)(p)=v(p)=1$.

*Hérédité.* Si $overline(v)(A)=overline(v)(B)=1$, alors
$ overline(v)(A => B)=1 => 1=1. $

Toutes ces formules valent donc 1 sous cette valuation. Or $not p$ vaut 0 sous la même valuation. Elle ne peut être équivalente à aucune formule construite uniquement avec des variables et des implications.

*Conclusion.* L'implication seule ne suffit pas.

=== Cas de la correction manuscrite : avec la constante fausse

La correction introduit explicitement 0 ($bot$). En autorisant cette constante, le théorème devient vrai.

- Négation :
  $ not A equiv (A => bot). $
- Disjonction :
  $ A or B equiv (not A => B) equiv ((A => bot) => B). $
- Conjonction :
  $ A and B equiv not (A => not B) $
  $ quad equiv ((A => (B => bot)) => bot). $
- Équivalence : on exprime $(A => B) and (B => A)$ avec la règle de conjonction.
  $ A <=> B equiv (((A => B) => ((B => A) => bot)) => bot). $

Par induction structurelle, on conserve les variables et les implications, et on traduit récursivement chaque autre connecteur avec les règles précédentes. Le résultat utilise uniquement l'implication et la constante fausse.

*Conclusion.* L'ensemble des symboles $=>$ et $bot$ suffit ; l'implication seule ne suffit pas si $bot$ n'est pas autorisé.

== Remarque sur les constantes

Si la grammaire de départ comprend les constantes $top$ et $bot$, elles peuvent aussi être éliminées dans les questions 1 et 2 en utilisant une variable propositionnelle $p$ : avec $and, not$, on utilise $p and not p$ pour $bot$ et sa négation pour $top$ ; avec $or, not$, on utilise $p or not p$ pour $top$ et sa négation pour $bot$. Dans la question 3 avec $bot$ autorisé, $top equiv (bot => bot)$.
