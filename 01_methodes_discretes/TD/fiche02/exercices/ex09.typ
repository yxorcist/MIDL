// Preuve par récurrence forte, simplifiée selon la copie manuscrite.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 9 — Jeu de dépilage

On part d'une pile de $n >= 1$ boîtes. Chaque division en deux piles non vides de tailles $a$ et $b$ rapporte $a times b$ points. Le jeu se termine lorsque chaque pile contient une seule boîte.

Montrons que toute manière de dépiler $n$ boîtes donne le score $n(n-1)/2$.

== Exemple : $n=8$

On sépare $8$ en $(4,4)$, puis le premier $4$ en $(2,2)$ et le second en $(3,1)$. On sépare ensuite $3$ en $(2,1)$, puis chacune des trois piles de $2$ en $(1,1)$.

Le score total est :

$
16+4+3+2+1+1+1=28= (8 times 7)/2.
$

== Preuve par récurrence forte

Notons $P(n)$ la propriété : « tout dépilage complet de $n$ boîtes rapporte $n(n-1)/2$ points ».

*Initialisation.* Pour $n=1$, aucune division n'est possible. Le score vaut $0 = (1 times (1-1))/2$. Donc $P(1)$ est vraie.

*Hypothèse de récurrence.* Soit $n >= 1$. Supposons $P(k)$ vraie pour tout entier $k$ tel que $1 <= k <= n$.

*Hérédité.* Considérons un dépilage quelconque de $n+1$ boîtes. Sa première division donne deux piles non vides de tailles $a$ et $b$, avec $a+b=n+1$.

On a donc $1 <= a,b <= n$. Par hypothèse de récurrence, les scores des dépilages complets des deux sous-piles valent respectivement $a(a-1)/2$ et $b(b-1)/2$, indépendamment des divisions choisies.

Le score total $G$ est alors :

$
G &= a times b + a(a-1)/2 + b(b-1)/2 \
  &= (2 a b + a^2-a+b^2-b)/2 \
  &= ((a+b)^2-(a+b))/2 \
  &= ((n+1)^2-(n+1))/2 \
  &= (n(n+1))/2.
$

Cette valeur ne dépend d'aucun choix de division. Donc $P(n+1)$ est vraie.

*Conclusion.* Par récurrence forte, pour tout entier $n >= 1$, tout dépilage complet de $n$ boîtes rapporte exactement $n(n-1)/2$ points.
