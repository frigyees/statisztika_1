// Rao--Blackwell--Kolmogorov theorem
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Rao--Blackwell--Kolmogorov-tétel <sec-rbk>

A tétel azt mondja meg, hogyan lehet egy meglévő torzítatlan becslést javítani, azaz a varianciáját csökkenteni, egy elégséges statisztikára való vetítéssel.

#theorem(name: [Rao--Blackwell--Kolmogorov])[
  Legyen $X_1, dots, X_n$ FAE minta a $PP_vt$ eloszlásból, legyen $T(uX)$ elégséges statisztika $vt$‑ra, és legyen $S(uX)$ torzítatlan becslés $Psi(vt)$‑ra. Ekkor az $U := EE_vt (S | T)$ változóra a következők igazak.
  + $U$ statisztika, azaz nem függ $vt$‑tól.
  + $U$ torzítatlan, azaz $EE_vt (U) = Psi(vt)$.
  + $U$ legalább olyan hatásos, mint $S$, azaz $Var_vt (U) <= Var_vt (S)$. Egyenlőség pontosan akkor áll, ha $S$ m.b. már $T$ függvénye.

  Ha $T$ teljes is, akkor $U$ az egyértelmű minimális szórású torzítatlan becslés (MVUE).
] <thm-rbk>

#proof[
  _(1) $U$ statisztika._ Az $U = EE_vt (S | T)$ a feltételes eloszláson keresztül elvileg függhetne $vt$‑tól. Mivel azonban $T$ elégséges, $uX$ feltételes eloszlása a $T = t$ feltétel mellett nem függ $vt$‑tól. Ezért $S = S(uX)$ feltételes eloszlása és feltételes várható értéke sem függ tőle. Tehát $U$ pusztán $T$ függvénye.

  _(2) Torzítatlanság._ A teljes várható érték tétele szerint
  $ EE_vt (U) = EE_vt (EE_vt (S | T)) = EE_vt (S) = Psi(vt). $

  _(3) Hatásosság._ A teljes variancia tétele szerint
  $ Var_vt (S) = underbrace(EE_vt (Var_vt (S | T)), >= 0) + Var_vt (EE_vt (S | T)) >= Var_vt (U). $
  Egyenlőség pontosan akkor áll, ha az első tag $0$, azaz $Var_vt (S | T) = 0$ m.b. Ez azt jelenti, hogy $S = EE(S | T) = U$ m.b., tehát $S$ eleve $T$ függvénye volt.

  _Egyértelműség teljesség mellett._ Legyen $U_1$ és $U_2$ két olyan torzítatlan becslés $Psi(vt)$‑ra, amely $T$ függvénye. Ekkor $g(T) := U_1 - U_2$ olyan függvénye $T$‑nek, amelyre $EE_vt (g(T)) = Psi(vt) - Psi(vt) = 0$ minden $vt$‑ra. A $T$ teljessége miatt $g(T) = 0$ m.b., azaz $U_1 = U_2$. Bármely torzítatlan becslést vetítünk tehát $T$‑re, ugyanazt az $U$‑t kapjuk. A (3) szerint így $U$ varianciája egyetlen torzítatlan becslésénél sem nagyobb, vagyis $U$ az MVUE. Ezt az állítást Lehmann--Scheffé-tételnek is nevezik.
]

#example(name: [Alkalmazások])[
  _Poisson._ A $T = sum_i X_i$ statisztika elégséges és teljes, mert a család egyparaméteres, teljes rangú exponenciális család. Az $Xbar = T\/n$ torzítatlan $lambda$‑ra és $T$ függvénye, így $Xbar$ a hatásos becslés $lambda$‑ra.

  _Exponenciális._ Az $"Exp"(lambda)$ családban $T = sum_i X_i$ szintén elégséges és teljes. Ha $n >= 2$, akkor a $lambda$ paraméterre az $(n-1)/n dot 1/Xbar = (n-1)/T$ statisztika torzítatlan. Mivel ez $T$ függvénye, a teljesség miatt hatásos.
]
