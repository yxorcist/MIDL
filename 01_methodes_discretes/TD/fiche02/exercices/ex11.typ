// Énoncé officiel TD02 ; questions 1 et 2 issues de la correction manuscrite.
// Question 3 complétée à partir du sujet. Implémentations Python ajoutées.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 11 — Définitions inductives de fonctions

Dans chaque cas, on utilise la construction de $NN$ : base $0$, successeur $n+1$.

== 1. Addition

Pour $m in NN$ fixé, $"somme"_m(n)=n+m$.

$
"somme"_m(0) &= m \
"somme"_m(n+1) &= "somme"_m(n)+1
$

== 2. Factorielle

$
"Fact"(0) &= 1 \
"Fact"(n+1) &= (n+1) times "Fact"(n)
$

== 3. Somme des entiers

$
sigma(n) = sum_(k=0)^n k
$

$
sigma(0) &= 0 \
sigma(n+1) &= sigma(n)+(n+1)
$

Dans les trois définitions, les relations de récurrence valent pour tout $n in NN$.

== Implémentation récursive en Python

Les arguments sont des entiers naturels ; chaque appel réduit $n$ de un jusqu'au cas de base.

```python
def somme(n, m):
    if n == 0:
        return m
    return somme(n - 1, m) + 1


def fact(n):
    if n == 0:
        return 1
    return n * fact(n - 1)


def sigma(n):
    if n == 0:
        return 0
    return sigma(n - 1) + n
```

*Exemples :* `somme(3, 5) == 8`, `fact(4) == 24` et `sigma(4) == 10`.

