// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 2 — Chiffrement par sac à dos

== 1. Déchiffrement

Sac facile $(2,7,16,29,59)$, module $N=133$, facilitateur $D=53$, cryptogramme $C=82$.

$ C D=82 times 53=4346 equiv 90 quad (mod 133). $

Algorithme glouton : $90-59=31$, $31-29=2$, $2-2=0$. Donc $90=2+29+59$ et le message est $(1,0,0,1,1)$.

Pour retrouver le compliqueur $E$ :

$ 133=2 times 53+27, quad 53=27+26, quad 27=26+1. $
$ 1=2 times 133-5 times 53. $

Donc $E equiv -5 equiv 128$ modulo 133 et le sac difficile est $(123,98,53,121,104)$.

Vérification : $123+121+104=348 equiv 82$ modulo 133.

== 2. Chiffrement — complément calculé

Le sac public est $(95,45,168,85,170)$, $N=184$ et le message $(0,1,0,0,1)$.

$ C equiv 45+170 equiv 31 quad (mod 184). $
