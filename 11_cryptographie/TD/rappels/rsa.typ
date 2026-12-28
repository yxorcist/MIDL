// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Rappels — RSA et autres familles de chiffres

== Construction des clés RSA

Rivest, Shamir et Adleman (1978). Le procédé repose sur la difficulté de factoriser un grand entier en deux facteurs premiers.

Choisir deux nombres premiers distincts $p,q$, puis calculer

$ n=p q, quad phi(n)=(p-1)(q-1). $

Choisir $1<e<phi(n)$ avec $op("pgcd")(e,phi(n))=1$. Calculer $d$ tel que $e d equiv 1$ modulo $phi(n)$ (algorithme d'Euclide étendu).
- Clé publique : $(e,n)$.
- Clé privée : $(d,n)$ ; conserver également secrets $p,q,phi(n)$.

== Chiffrement et déchiffrement

Découper le message binaire en blocs représentant des entiers $0<=M<n$ ; on peut choisir la plus grande longueur $m$ vérifiant $2^m<=n$.

$ C equiv M^e quad (mod n), quad M equiv C^d quad (mod n). $

Lorsque $M$ est premier avec $n$, écrire $e d=1+k phi(n)$ et appliquer Euler : $M^(e d)=M(M^(phi(n)))^k equiv M$ modulo $n$.

Complément de justification : même si $M$ n'est pas premier avec $n$, la congruence est vraie modulo chacun des premiers $p$ et $q$ (soit $M$ est divisible par le premier, soit on applique Fermat). Le théorème chinois donne alors le résultat modulo $n$.

== Exemples des notes

- $p=3$, $q=5$, $n=15$, $phi(n)=8$, $e=7$, $d=7$.
- $p=23$, $q=37$, $n=851$, $phi(n)=792$, $e=53$, $d=269$.
  #table(columns: 5, align:center, [Bloc],[121],[109],[102],[444],
  [Chiffré],[729],[352],[411],[222])
  Les blocs ont 9 bits et le déchiffrement par l'exposant 269 restitue les quatre nombres initiaux.
- $p=11$, $q=17$, $n=187$, $phi(n)=160$, $e=13$, $d=37$.
  $4^13 equiv 174$ modulo 187 et $174^37 equiv 4$ modulo 187.

Si $n$ et $phi(n)$ sont connus, on retrouve $p+q=n+1-phi(n)$ et $p q=n$, donc $p$ et $q$ sont les racines de $X^2-(n+1-phi(n))X+n$. Pour $n=187$ et $phi(n)=160$, la somme vaut 28 et on retrouve 11 et 17.

== Autres familles

Chiffrement affine : $f(x) equiv a x+b$ modulo $n$ (taille de l'alphabet), où $op("pgcd")(a,n)=1$. Le déchiffrement est $g(x) equiv a'x+b'$ avec $a'=a^(-1)$ et $b' equiv -a' b$ modulo $n$.

Les codes par substitution et permutation appartiennent aux familles classiques. Contrairement au sac à dos, les deux exponentiations RSA sont réciproques sur les classes modulo $n$.
