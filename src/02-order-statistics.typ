// Distribution and density of order statistics
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Rendezett minta <sec-order>

#topic[Rendezett minta marginális eloszlás- és sűrűségfüggvénye.]

== A rendezett minta

#definition(name: [Rendezett minta])[
  Az $X_1, dots, X_n$ minta _rendezett mintája_ $os(1) <= os(2) <= dots <= os(n)$, azaz a mintaelemek nemcsökkenő sorrendben. Itt $os(k)$ a $k$‑adik legkisebb érték. A _mintaterjedelem_ $os(n) - os(1)$.
]

Az eredeti $X_i$ változók függetlenek és azonos eloszlásúak, a rendezett $os(k)$ változók viszont már nem. A rendezés függőséget visz be, hiszen például $os(1) <= os(2)$ mindig teljesül. Az egyes rendezett elemek eloszlása is különböző, így a minimumé más, mint a mediáné.

A továbbiakban feltesszük, hogy az $X_i$‑k közös eloszlása abszolút folytonos, $F$ eloszlásfüggvénnyel és $f = F'$ sűrűségfüggvénnyel. Ekkor két mintaelem egyenlőségének valószínűsége $0$, tehát a rendezés $1$ valószínűséggel szigorú.

== A $k$‑adik rendezett elem eloszlásfüggvénye

#theorem(name: [A $k$‑adik rendezett elem eloszlásfüggvénye])[
  $ F_((k)) (x) = PP(os(k) <= x) = sum_(j=k)^n binom(n, j) F(x)^j (1 - F(x))^(n-j). $
] <thm-order-cdf>

#proof[
  Az $os(k) <= x$ esemény pontosan akkor következik be, ha legalább $k$ mintaelem esik $(-oo, x]$‑be. Az egyes $X_i <= x$ események függetlenek, és mindegyik valószínűsége $p := F(x)$. Az $x$‑nél nem nagyobb elemek $Z$ száma ezért $Bin(n, p)$ eloszlású, és így
  $ F_((k)) (x) = PP(Z >= k) = sum_(j=k)^n binom(n, j) p^j (1-p)^(n-j). $
]

== A $k$‑adik rendezett elem sűrűségfüggvénye

#theorem(name: [A $k$‑adik rendezett elem sűrűsége])[
  $ f_((k)) (x) = n!/((k-1)! thin (n-k)!) thin F(x)^(k-1) (1 - F(x))^(n-k) f(x). $
] <thm-order-pdf>

#proof(head: [Infinitezimális (heurisztikus) levezetés])[
  Annak valószínűsége, hogy $os(k)$ egy keskeny $[x, x + dif x)$ sávba esik, megegyezik azzal, hogy a mintaelemek közül pontosan egy esik ebbe a sávba, pontosan $k-1$ esik alá, a $(-oo, x)$ félegyenesre, és pontosan $n-k$ fölé, az $[x + dif x, oo)$ félegyenesre. Az $n$ elem ilyen háromfelé osztásának valószínűsége a multinomiális együtthatóval
  $ f_((k)) (x) dif x = n!/((k-1)! thin 1! thin (n-k)!) thin underbrace(F(x)^(k-1), k-1 "alul") quad underbrace((f(x) dif x), 1 "a sávban") quad underbrace((1 - F(x))^(n-k), n-k "felül"). $
  Az állítás $dif x$‑szel osztva adódik.
]

#proof(head: [Szigorú levezetés deriválással])[
  Deriváljuk a @thm-order-cdf képletét. Legyen $p = F(x)$, ekkor $p' = f(x)$, és
  $ f_((k)) (x) = dif/(dif x) F_((k)) (x) = sum_(j=k)^n binom(n, j) (j p^(j-1) (1-p)^(n-j) - (n-j) p^j (1-p)^(n-j-1)) f(x). $
  Használjuk fel a $binom(n, j) j = n binom(n-1, j-1)$ és a $binom(n, j) (n-j) = n binom(n-1, j)$ azonosságot. A $j$‑edik tag pozitív, illetve negatív része ekkor
  $ n binom(n-1, j-1) p^(j-1) (1-p)^(n-j) f(x), quad quad n binom(n-1, j) p^j (1-p)^(n-j-1) f(x). $
  Az utóbbi éppen a $(j+1)$‑edik tag pozitív része, így az összeg teleszkopikus. A $j = n$ tag negatív része $0$, ezért csak a $j = k$ tag pozitív része marad:
  $ f_((k)) (x) &= n binom(n-1, k-1) p^(k-1) (1-p)^(n-k) f(x) \
    &= n!/((k-1)! thin (n-k)!) thin F(x)^(k-1) (1 - F(x))^(n-k) f(x). $
]

#corollary(name: [Minimum és maximum])[
  $ f_((1)) (x) = n (1 - F(x))^(n-1) f(x), quad quad f_((n)) (x) = n F(x)^(n-1) f(x). $
]

Ezek közvetlenül is láthatók. A maximumra $F_((n)) (x) = PP("minden" X_i <= x) = F(x)^n$, amelynek deriváltja $n F(x)^(n-1) f(x)$. A minimumra hasonlóan $PP(os(1) > x) = (1 - F(x))^n$.

== Együttes sűrűségfüggvény

#theorem(name: [A rendezett minta együttes sűrűsége])[
  A teljes rendezett minta együttes sűrűsége
  $ f_((1), dots, (n)) (y_1, dots, y_n) = cases(
      n! thin product_(i=1)^n f(y_i)\, quad & y_1 < y_2 < dots < y_n\,,
      0\, & "egyébként."
    ) $
]

#proof[
  Az eredeti minta elemei függetlenek, így együttes sűrűségük $g(x_1, dots, x_n) = product_(i=1)^n f(x_i)$ az egész $RR^n$‑en. A koordináták nagyságrendi sorrendje szerint $RR^n$ egy nullmértékű halmaztól eltekintve $n!$ nyílt tartományra bomlik, ezek az ${x_(sigma(1)) < dots < x_(sigma(n))}$ halmazok, ahol $sigma$ befutja az összes permutációt. A rendezés mindegyiket az ${y_1 < dots < y_n}$ tartományra képezi. Egy $y_1 < dots < y_n$ kimenetnek tehát pontosan $n!$ ősképe van. A $sigma$ permutációhoz az az $ux$ tartozik, amelyre $x_(sigma(i)) = y_i$.

  A sűrűségtranszformáció szabálya szerint az együttes sűrűség az ősképekben felvett sűrűségek összege, az inverz leképezések Jacobi-determinánsának abszolút értékével súlyozva. Itt mindegyik inverz koordinátapermutáció, amelynek Jacobi-determinánsa $plus.minus 1$, tehát mindegyik súly $1$. A $g$ függvény szimmetrikus a koordináták cseréjére, így mind az $n!$ ősképben ugyanazt a $product_i f(y_i)$ értéket veszi fel. A rendezett tartományon ezért
  $ f_((1), dots, (n)) (y_1, dots, y_n) = sum_(sigma in S_n) product_(i=1)^n f(y_i) dot 1 = n! product_(i=1)^n f(y_i). $
  A tartományon kívül a sűrűség $0$, mert az ottani pontoknak nincs ősképük.
]

#example(name: [Két rendezett elem együttes sűrűsége])[
  Ha $j < k$ és $u < v$, akkor
  $ f_((j),(k)) (u, v) = &n!/((j-1)! thin (k-1-j)! thin (n-k)!) \
    &dot F(u)^(j-1) (F(v) - F(u))^(k-1-j) (1 - F(v))^(n-k) f(u) f(v). $
  A gondolatmenet ugyanaz a multinomiális leszámlálás, mint a $k$‑adik elem sűrűségénél. Az $u$ alá $j-1$ elem esik, az $u$ körüli sávba $1$, az $(u, v)$ intervallumba $k-1-j$, a $v$ körüli sávba $1$, és a $v$ fölé $n-k$. Az $R = os(n) - os(1)$ mintaterjedelem eloszlása ebből a $j = 1$, $k = n$ esetben, a $v - u = r$ helyettesítéssel és integrálással kapható meg.
]
