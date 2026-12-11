// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 2 — Nombres premiers

== Question 1

Si $n$ est composé, écrivons $n=a b$ avec $1<a<=b<n$. Si $a>sqrt(n)$, alors $b>=a>sqrt(n)$, d'où $a b>n$, contradiction. Ainsi $a<=sqrt(n)$ ; tout facteur premier de $a$ est également un facteur premier de $n$ inférieur ou égal à $sqrt(n)$. Pour les entiers inférieurs à 100, il suffit donc de tester 2, 3, 5 et 7.

Crible d'Ératosthène : écarter 1, conserver successivement 2, 3, 5 et 7, puis éliminer leurs multiples stricts. Les 25 nombres restants sont :

$ 2,3,5,7,11,13,17,19,23,29,31,37,41,43,47, $
$ 53,59,61,67,71,73,79,83,89,97. $

== Question 2

$ 120=2^3 times 3 times 5 $
$ 16758=2 times 8379=2 times 3 times 2793 $
$ =2 times 3^2 times 931=2 times 3^2 times 7^2 times 19. $

== Question 3

#table(columns: (auto, auto, 1fr), [*Entier*], [*Conclusion*], [*Justification*],
[97],[Premier],[Tester 2, 3, 5, 7.],
[109],[Premier],[Tester 2, 3, 5, 7.],
[117],[Composé],[$117=3^2 times 13$.],
[271],[Premier],[Tester 2, 3, 5, 7, 11, 13 ; $16<sqrt(271)<17$.],
[323],[Composé],[$323=17 times 19$.],
[401],[Premier],[Tester 2, 3, 5, 7, 11, 13, 17, 19.],
[527],[Composé],[$527=17 times 31$.],
[719],[Premier],[Tester 2, 3, 5, 7, 11, 13, 17, 19, 23.])

Les deux derniers cas sont complétés par déduction ; ils ne sont pas visibles dans les notes.
