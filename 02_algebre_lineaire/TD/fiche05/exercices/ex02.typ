// source-note: Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 05–06
// source-confidence: high
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 2 — Polynôme annulateur et trace

Soient $P(X)=(X-1)(X-2)$ et
$ A=mat(-1,2,2;-2,3,2;-1,1,2), quad B=mat(-2,-4,2;2,4,-1;-2,-2,3). $

== 1. Polynôme annulateur
Par multiplication,
$ A^2=3A-2I_3, quad B^2=3B-2I_3. $
Donc $P(A)=P(B)=0$.

== 2. Diagonalisation
$P$ est scindé sur $RR$ à racines simples. Les deux matrices sont donc diagonalisables.

== 3. Similarité
$"tr"(A)=4$ et $"tr"(B)=5$. La trace étant invariante par similarité, $A$ et $B$ ne sont pas semblables.

== 4. Spectre de A
Les valeurs propres sont incluses dans $\{1,2\}$. Si $m_1,m_2$ sont leurs multiplicités (éventuellement nulles), on a
$ m_1+m_2=3, quad m_1+2m_2=4. $
Ainsi $m_1=2$, $m_2=1$ et
$ chi_A(X)=(X-1)^2(X-2). $

== 5. Spectre de B
De même,
$ m_1+m_2=3, quad m_1+2m_2=5. $
Donc $m_1=1$, $m_2=2$ et
$ chi_B(X)=(X-1)(X-2)^2. $

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_diagonalisation-trigonalisation.pdf et notes manuscrites 11.56.57, pages 05–06. 
]
