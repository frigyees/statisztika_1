// Categorical variables, contingency tables, chi-square tests
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= $chi^2$‑próbák <sec-chi>

#topic[Kategorikus változók, kontingenciatáblák, $chi^2$‑próbák.]

== A $chi^2$‑statisztika és határeloszlása

A $chi^2$‑próbák _nem paraméteres_ próbák, amelyek megfigyelt és várt cellagyakoriságokat hasonlítanak össze. Legyen $A_1, dots, A_r$ teljes eseményrendszer, és $H_0: PP(A_i) = p_i$, ahol $p_i > 0$ és $sum_(i=1)^r p_i = 1$. Jelölje $nu_i$ az $A_i$ gyakoriságát $n$ független megfigyelésben, így $sum_i nu_i = n$. A $H_0$ alatt $(nu_1, dots, nu_r)$ polinomiális eloszlású.

#theorem(name: [Pearson])[
  A $H_0$ alatt $n -> oo$ esetén
  $ chi^2 := sum_(i=1)^r (nu_i - n p_i)^2/(n p_i) dto chi^2(r - 1). $
] <thm-pearson>

#keep[
  A képlet az $O_i = nu_i$ megfigyelt (observed) és az $E_i = n p_i$ várt (expected) gyakoriságokkal
  $ chi^2 = sum_i (O_i - E_i)^2/E_i. $
]

*A szabadsági fok.* A $nu_i$ várható értéke $n p_i$, szórásnégyzete $n p_i (1 - p_i)$, amely kis $p_i$ mellett közelítőleg $n p_i$. A $(nu_i - n p_i)\/sqrt(n p_i)$ tag tehát ekkor közelítőleg standard normális, és a négyzetösszeg $chi^2$‑szerű. Ha a tagok függetlenek lennének, akkor az $r$ darab négyzet összege $chi^2(r)$ eloszlást adna. A $sum_i nu_i = n$ kényszer azonban lineáris kapcsolatot teremt közöttük, és ez egy szabadsági fokot elvesz. Innen adódik az $r - 1$.

== Illeszkedésvizsgálat

=== Diszkrét eset

/ (M): $X_1, dots, X_n$ FAE minta, ahol $X$ értékkészlete a véges ${x_1, dots, x_r}$ halmaz.

/ (H): $H_0: PP(X = x_i) = p_i$ minden $i = 1, dots, r$ esetén, $H_1$ ennek tagadása.

/ (S): A $nu_i = |{k : X_k = x_i}|$ és az $E_i = n p_i$ jelöléssel
  $ chi^2 = sum_(i=1)^r (nu_i - n p_i)^2/(n p_i) dtoH chi^2(r - 1). $

/ (R): Pearson tételét az $A_i = {X = x_i}$ teljes eseményrendszerre alkalmazzuk.

/ (D): Elutasítjuk $H_0$‑t, ha $chi^2 >= chi^2_(1-epsilon) (r - 1)$.

=== Abszolút folytonos eset

/ (M): $X_1, dots, X_n$ FAE minta, ahol $X$ abszolút folytonos, és $F_0$ adott eloszlásfüggvény.

/ (H): $H_0: PP(X <= x) = F_0 (x)$ minden $x$‑re, $H_1$ ennek tagadása.

/ (S): Osszuk fel a számegyenest $r$ intervallumra a $-oo = a_0 < a_1 < dots < a_r = oo$ osztópontokkal úgy, hogy minden intervallumra legalább körülbelül $5$ várt megfigyelés jusson. Legyen
  $ nu_i = abs({k : X_k in [a_(i-1), a_i)}), quad quad p_i = F_0 (a_i) - F_0 (a_(i-1)), quad quad E_i = n p_i. $
  A próbastatisztika ugyanaz a Pearson-féle összeg:
  $ chi^2 = sum_(i=1)^r (nu_i - n p_i)^2/(n p_i) dtoH chi^2(r - 1). $

/ (R): A folytonos eloszlást diszkretizáljuk. Az $A_i = {X in [a_(i-1), a_i)}$ események teljes eseményrendszert alkotnak, és $H_0$ alatt a valószínűségük $p_i$, ezért Pearson tétele alkalmazható rájuk. Ha $F_0$‑nak $s$ darab paraméterét is a mintából becsüljük, akkor a szabadsági fok $r - 1 - s$‑re csökken.

/ (D): Elutasítjuk $H_0$‑t, ha $chi^2 >= chi^2_(1-epsilon) (r - 1)$.

== Homogenitásvizsgálat

Azt vizsgáljuk, hogy két vagy több minta származhat-e azonos eloszlásból. A két minta esetét írjuk le.

/ (M): $X_1, dots, X_n tilde F$ és $Y_1, dots, Y_m tilde G$ egymástól független FAE minták.

/ (H): $H_0: F = G$, $H_1: F != G$.

/ (S): Rögzítsünk egy közös, $r$ kategóriából álló felosztást. Jelölje $nu_(1 j)$ az első, $nu_(2 j)$ a második minta $j$‑edik kategóriába eső elemeinek számát, és legyen a kategória összgyakorisága $C_j = nu_(1 j) + nu_(2 j)$, ahol $j = 1, dots, r$. A $H_0$ alatt a közös kategóriavalószínűség becslése $hat(p)_j = C_j\/(n + m)$, így a várt gyakoriságok $E_(1 j) = n hat(p)_j$ és $E_(2 j) = m hat(p)_j$. A próbastatisztika
  $ chi^2 = sum_(ell in {1, 2}) sum_(j=1)^r (nu_(ell j) - E_(ell j))^2/E_(ell j) dtoH chi^2(r - 1). $

/ (R): Ha a két minta azonos eloszlású, akkor kategóriánként közös $p_j$ valószínűség van, amelyet a két mintát egyesítve becslünk. A $2 times r$ cella közül a két rögzített sorösszeg ($n$ és $m$) miatt $2(r - 1)$ cella szabad. A $hat(p)_j$ becslések összege $1$, ezért $r - 1$ független paramétert becslünk. A szabadsági fok így $2(r - 1) - (r - 1) = r - 1$.

/ (D): Elutasítjuk $H_0$‑t, ha $chi^2 >= chi^2_(1-epsilon) (r - 1)$.

== Függetlenségvizsgálat

Azt vizsgáljuk, hogy egy $(X, Y)$ kétdimenziós minta komponensei függetlenek-e. Ilyen kérdés például, hogy függ-e a hajszín a szemszíntől, vagy egy termék minősége a gyártósortól. Az első példában a kontingenciatábla sorai a hajszín, oszlopai a szemszín kategóriái.

/ (M): $(X_1, Y_1), dots, (X_n, Y_n)$ FAE minta, ahol $X$ az $A_1, dots, A_r$, $Y$ pedig a $B_1, dots, B_s$ teljes eseményrendszer szerint sorolható be.

/ (H): $H_0: PP(A_i inter B_j) = PP(A_i) PP(B_j)$ minden $i, j$‑re (függetlenség), $H_1$ ennek tagadása.

/ (S): A $nu_(i j) = |{k : X_k in A_i, thin Y_k in B_j}|$ gyakoriságok $r times s$ méretű _kontingenciatáblát_ alkotnak, amelynek marginális összegei $nu_(i dot) = sum_j nu_(i j)$ és $nu_(dot j) = sum_i nu_(i j)$. A peremvalószínűségek becslése $hat(PP)(A_i) = nu_(i dot)\/n$ és $hat(PP)(B_j) = nu_(dot j)\/n$, így a függetlenség melletti várt gyakoriság
  $ E_(i j) = n dot nu_(i dot)/n dot nu_(dot j)/n = (nu_(i dot) thin nu_(dot j))/n. $
  #keep[
    A próbastatisztika
    $ chi^2 = sum_(i=1)^r sum_(j=1)^s (nu_(i j) - E_(i j))^2/E_(i j) dtoH chi^2((r - 1)(s - 1)). $
  ]

/ (R): Függetlenség esetén a cellavalószínűségek szorzat alakúak. Az ismeretlen peremvalószínűségeket a marginális relatív gyakoriságokkal becsüljük. Ezek összege az $i$ és a $j$ index szerint is $1$, ezért $(r - 1) + (s - 1)$ független paramétert becslünk. A szabadsági fok így $(r s - 1) - (r - 1) - (s - 1) = (r - 1)(s - 1)$.

/ (D): Elutasítjuk $H_0$‑t, ha $chi^2 >= chi^2_(1-epsilon) ((r - 1)(s - 1))$.
