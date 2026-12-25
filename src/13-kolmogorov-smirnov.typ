// Kolmogorov--Smirnov tests
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Kolmogorov--Szmirnov-próba <sec-ks>

A Kolmogorov--Szmirnov-próbák _eloszlásmentes_ illeszkedés- és homogenitásvizsgálatok, vagyis a próbastatisztika $H_0$ alatti eloszlása nem függ a vizsgált eloszlástól. A próbastatisztika a tapasztalati és az elméleti eloszlásfüggvény, illetve két tapasztalati eloszlásfüggvény legnagyobb eltérése. A Glivenko--Cantelli-tétel (@thm-gc) szerint $H_0$ alatt ez az eltérés $0$‑hoz tart. Az alábbi határeloszlás-tételek a konvergencia sebességét is megadják, és ebből adódik a $sqrt(n)$‑es nagyítás.

== Miért $sqrt(n)$ a helyes nagyítás?

Rögzített $x$‑re $n Fn (x) tilde Bin(n, F(x))$, így $Fn (x)$ szórása $sqrt(F(x)(1 - F(x))\/n)$, amely $1\/sqrt(n)$ nagyságrendű. Ahhoz tehát, hogy a $sup_x abs(Fn (x) - F(x))$ eltérésnek nemelfajuló határeloszlása legyen, $sqrt(n)$‑nel kell felnagyítani. Ha $F$ folytonos, akkor a (Kolmogorov-, illetve Szmirnov-féle) határeloszlás nem függ $F$‑től, mert az $U_i := F(X_i) tilde cal(U)[0, 1]$ transzformáció minden folytonos esetet az egyenletes eloszlásra vezet vissza. Ez az eloszlásmentesség oka.

== Egymintás Kolmogorov-próba (kétoldali)

/ (M): $X_1, dots, X_n tilde F$ FAE minta, ahol $F$ folytonos, és $F_0$ adott folytonos eloszlásfüggvény.

/ (H): $H_0: F = F_0$, $H_1: F != F_0$.

/ (S): A próbastatisztika $D_n = sup_(x in RR) abs(Fn (x) - F_0 (x))$. A $H_0$ alatt $sqrt(n) thin D_n dto K$, ahol $K$ a _Kolmogorov-eloszlás_, azaz $z > 0$ esetén
  $ PP(sqrt(n) thin D_n < z) stretch(->)^(n -> oo) K(z) = sum_(i=-oo)^oo (-1)^i e^(-2 i^2 z^2) = 1 - 2 sum_(i=1)^oo (-1)^(i-1) e^(-2 i^2 z^2), $
  és $K(z) = 0$, ha $z <= 0$.

/ (R): $D_n$ a tapasztalati és az elméleti eloszlásfüggvény legnagyobb függőleges eltérése. Mivel $Fn$ lépcsős, a szuprémumot elég a mintaelemeknél, mindkét oldali határértékben kiértékelni:
  $ D_n = max_(1 <= i <= n) max(abs(i/n - F_0 (os(i))), thick abs((i-1)/n - F_0 (os(i)))). $
  A $sqrt(n)$‑es nagyítást az előző alszakasz indokolja.

/ (D): Elutasítjuk $H_0$‑t $epsilon$ szinten, ha $sqrt(n) thin D_n >= K^(-1)(1 - epsilon)$, ahol $K^(-1)(1 - epsilon)$ a Kolmogorov-eloszlás táblázatból ismert $(1-epsilon)$‑kvantilise.

== Egymintás Szmirnov-próba (egyoldali)

/ (M): Ugyanaz, mint a Kolmogorov-próbánál.

/ (H): $H_0: F = F_0$, $H_1: F > F_0$. Az $F < F_0$ eset tükrözéssel kapható.

/ (S): A próbastatisztika $D_n^+ = sup_x (Fn (x) - F_0 (x))$. A $H_0$ alatt $sqrt(n) thin D_n^+ dto S$, ahol $S(z) = 1 - e^(-2 z^2)$, ha $z > 0$, és $S(z) = 0$ egyébként.

/ (R): Csak az egyik irányú, előjeles eltérés legnagyobb értékét nézzük, ezért a határeloszlás egyszerűbb a Kolmogorov-eloszlásnál. A $sqrt(n)$‑es nagyítás indoklása ugyanaz.

/ (D): Elutasítjuk $H_0$‑t, ha $sqrt(n) thin D_n^+ >= S^(-1)(1 - epsilon)$.

== Kétmintás eset (homogenitásvizsgálat)

/ (M): $X_1, dots, X_n tilde F$ és $Y_1, dots, Y_m tilde G$ egymástól független FAE minták, $F$ és $G$ folytonos, a tapasztalati eloszlásfüggvények $Fn$ és $G_m^*$.

/ (H): $H_0: F = G$. Az alternatíva $H_1: F != G$ (kétoldali, Kolmogorov-típus) vagy $H_1: F > G$ (egyoldali, Szmirnov-típus).

/ (S): Ha $H_0$ alatt $n, m -> oo$, akkor
  $ sqrt((n m)/(n + m)) thin sup_x abs(Fn (x) - G_m^* (x)) dto K, $
  és az előjeles változat határeloszlása $S$.

/ (R): Az $(n m)/(n + m)$ mennyiség, az $1/n + 1/m$ reciproka, a két minta együttes effektív mintamérete. Az $Fn (x) - G_m^* (x)$ különbség szórása $H_0$ alatt $sqrt(F(x)(1 - F(x))(1\/n + 1\/m))$, és ezt normálja az effektív mintaméret gyöke. Az eloszlásmentesség itt is abból adódik, hogy $F = G$ esetén a két minta együtt visszavezethető az egyenletes eloszlásra.

/ (D): Elutasítjuk $H_0$‑t, ha az (S)-beli statisztika legalább $K^(-1)(1 - epsilon)$, illetve az egyoldali esetben legalább $S^(-1)(1 - epsilon)$.
