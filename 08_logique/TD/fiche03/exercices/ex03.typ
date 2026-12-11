// source-note: TD3 imprimé 2026–2027, page 2, exercice 3. Correction recoupée avec les notes manuscrites du 7 décembre 2026.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 3 — Modélisation en logique des prédicats

== Prédicats de l'énoncé

- $"Entier"(x)$ : $x$ est un entier.
- $"Premier"(x)$ : $x$ est premier.
- $"Pair"(x)$ : $x$ est pair.
- $"Inferieur"(x,y)$ : $x < y$.

== Question 1

=== (a) Aucun entier premier supérieur à 2 n'est pair.

$ forall n (("Entier"(n) and "Premier"(n) and "Inferieur"(2,n)) => not "Pair"(n)) $

Pour tout objet $n$, si $n$ est entier, premier et strictement supérieur à 2, alors $n$ n'est pas pair.

L'implication restreint la propriété aux objets qui satisfont les trois conditions. Attention à l'ordre des arguments : « supérieur à 2 » se traduit par $"Inferieur"(2,n)$.

=== (b) Pour tout entier, il y a un entier premier plus grand que lui.

$ forall n ("Entier"(n) => exists m ("Entier"(m) and "Premier"(m) and "Inferieur"(n,m))) $

Le quantificateur universel porte sur tous les objets du domaine : l'implication restreint la condition aux entiers. Le quantificateur existentiel impose l'existence d'un objet $m$ vérifiant simultanément les trois propriétés.

Attention à l'ordre des arguments : $"Inferieur"(n,m)$ signifie $n<m$. Inverser les arguments exprimerait l'existence d'un entier premier plus petit, contrairement à l'énoncé.

Ne pas oublier $"Premier"(m)$. Le quantificateur $exists m$ est placé dans la portée de $forall n$ : l'entier premier choisi peut dépendre de $n$.

== Question 2

$ forall x (("Pair"(x) and "Premier"(x)) => "Inferieur"(x,100)) $

Tout nombre pair et premier est strictement inférieur à 100.

Il s'agit de traduire la formule, non de la remplacer par une autre propriété mathématique.

== À retenir

$ forall x (A(x) => B(x)) $

Tous les objets qui satisfont $A$ satisfont $B$.

$ exists x (A(x) and B(x)) $

Il existe un objet qui satisfait simultanément $A$ et $B$.
