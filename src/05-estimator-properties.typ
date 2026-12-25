// Properties of estimators
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Becslések tulajdonságai <sec-properties>

#topic[Statisztikai becslések elvárt tulajdonságai.]

Egy becslés olyan $hat(vt) = T(uX)$ statisztika, amellyel a $vt$ paramétert vagy annak egy $Psi(vt)$ függvényét közelítjük. Az alábbi tulajdonságok azt fogalmazzák meg, mit várunk el egy jó becsléstől.

== Torzítatlanság

#definition(name: [Torzítatlanság])[
  $T(uX)$ _torzítatlan_ becslés $Psi(vt)$‑ra, ha $EE_vt (T(uX)) = Psi(vt)$ minden $vt in Theta$‑ra. A _torzítás_ $b(vt) = EE_vt (T) - Psi(vt)$.
]

A torzítatlan becslés sok független ismétlés átlagában eltalálja a célt, tehát nem becsül szisztematikusan alá vagy fölé.

#proposition(name: [A mintaátlag és a korrigált variancia torzítatlansága])[
  $Xbar$ mindig torzítatlan becslés a várható értékre, azaz $EE_vt (Xbar) = EE_vt (X_1)$, ha ez véges. Az empirikus variancia torzított, mert $EE snsq = (n-1)/n sigma^2$. Az $scsq = n/(n-1) snsq$ korrigált variancia ezért torzítatlan a $sigma^2$ szórásnégyzetre.
] <prop-unbiased>

#proof[
  A várható érték linearitása miatt $EE Xbar = 1/n sum_i EE X_i = EE X_1$. A varianciához legyen $mu = EE X_1$. A Steiner-formula szerint
  $ sum_i (X_i - Xbar)^2 = sum_i (X_i - mu)^2 - n (Xbar - mu)^2. $
  Itt $EE(X_i - mu)^2 = sigma^2$, és a tagok függetlensége miatt $EE(Xbar - mu)^2 = Var(Xbar) = sigma^2\/n$. Várható értéket véve
  $ EE(sum_i (X_i - Xbar)^2) = n sigma^2 - n dot sigma^2/n = (n-1) sigma^2. $
  Ebből $n$‑nel osztva $EE snsq = (n-1)/n sigma^2$, $(n-1)$‑gyel osztva $EE scsq = sigma^2$ adódik. Az $n-1$ osztó azt a szabadságifok-veszteséget kompenzálja, hogy $mu$ helyett a mintából becsült $Xbar$ köré centráltunk.
]

== Hiba négyzetes középben (MSE)

#definition(name: [MSE])[
  A $T$ becslés _négyzetes középben vett hibája_
  $ MSE_vt (T) = EE_vt ((T - Psi(vt))^2) = Var_vt (T) + b(vt)^2. $
] <def-mse>

Az MSE a teljes négyzetes hiba. A második egyenlőség, a _szórás--torzítás felbontás_ mutatja, hogy a hiba két forrásból ered, a becslés ingadozásából ($Var$) és a szisztematikus eltérésből ($b^2$). A felbontás azért igaz, mert a négyzet kibontásakor a kereszttagra $EE[(T - EE T)(EE T - Psi)] = 0$.

== Hatásosság (minimális szórás)

#definition(name: [Hatásosság])[
  A $T_1$ torzítatlan becslés _legalább olyan hatásos_, mint a $T_2$ torzítatlan becslés, ha $Var_vt (T_1) <= Var_vt (T_2)$ minden $vt$‑ra. A $T$ becslés _hatásos (efficiens)_, ha torzítatlan, és minden más torzítatlan becslésnél legalább olyan hatásos. Más néven _minimális szórású torzítatlan becslés_ (MVUE).
]

Torzítatlan becslések közül azt részesítjük előnyben, amelyik a legkevésbé ingadozik. Az összehasonlítás csak torzítatlan becslések között értelmes, mert egy torzított becslés szórásnégyzete akkor is lehet kicsi, ha a becslés rossz.

#theorem(name: [A hatásos becslés egyértelműsége])[
  Ha $T_1$ és $T_2$ ugyanarra a $Psi(vt)$‑ra hatásos becslés, akkor $PP_vt (T_1 = T_2) = 1$. A hatásos becslés tehát, ha létezik, lényegében egyértelmű.
]

#proof[
  Legyen $sigma^2 = Var_vt (T_1) = Var_vt (T_2)$, hiszen a hatásosság miatt mindkettő a minimális szórásnégyzet. Tekintsük a $T = 1/2 (T_1 + T_2)$ becslést. Ez is torzítatlan, és a Cauchy--Schwarz-egyenlőtlenség szerint $Cov_vt (T_1, T_2) <= sqrt(Var_vt T_1 thin Var_vt T_2) = sigma^2$, így
  $ Var_vt (T) = 1/4 (Var_vt T_1 + Var_vt T_2 + 2 Cov_vt (T_1, T_2)) <= 1/4 (sigma^2 + sigma^2 + 2 sigma^2) = sigma^2. $
  Mivel $sigma^2$ a minimális szórásnégyzet, $Var_vt (T) >= sigma^2$ is teljesül. Tehát $Var_vt (T) = sigma^2$, így $Cov_vt (T_1, T_2) = sigma^2$, vagyis a Cauchy--Schwarz-egyenlőtlenségben egyenlőség áll. Ha $sigma^2 = 0$, akkor mindkét becslés m.b. a $Psi(vt)$ konstans. Ha $sigma^2 > 0$, akkor az egyenlőség miatt a két centrált becslés m.b. arányos, $T_1 - Psi(vt) = c thin (T_2 - Psi(vt))$. Az azonos szórásnégyzetekből $abs(c) = 1$, a pozitív kovarianciából $c > 0$ következik. Így $c = 1$, azaz $T_1 = T_2$ m.b.
]

#remark[
  A lineáris torzítatlan becslések közül $Xbar$ a leghatásosabb a várható értékre, ha az első két momentum létezik. Ha a minta teljes rangú exponenciális családból származik, és a $t_j$ függvények között szerepel $t_j (x) = x$, akkor $Xbar$ az összes torzítatlan becslés közül is a leghatásosabb a várható értékre.
] <rem-mean>

== Konzisztencia

A konzisztencia aszimptotikus elvárás, amely szerint a mintaméret növelésével a becslés tart a becsült értékhez. A konvergenciafajtáknak (@sec-conv) megfelelően több változata van.

#definition(name: [Konzisztencia])[
  A $T(uX_n)$ statisztikasorozat a $Psi(vt)$
  - _gyengén konzisztens_ becslése, ha $T(uX_n) -> Psi(vt)$ sztochasztikusan, azaz minden $epsilon > 0$‑ra
    $ PP_vt (abs(T(uX_n) - Psi(vt)) >= epsilon) -> 0; $
  - _erősen konzisztens_ becslése, ha $T(uX_n) -> Psi(vt)$ m.b.;
  - _négyzetes középben konzisztens_ becslése, ha $EE_vt (T(uX_n)^2) < oo$, továbbá
    $ EE_vt ((T(uX_n) - Psi(vt))^2) -> 0, $

  mindezt minden $vt in Theta$‑ra.
]

#theorem(name: [A konzisztenciafajták összefüggései])[
  + Ha egy becslés erősen konzisztens, akkor gyengén is konzisztens.
  + Ha egy becslés négyzetes középben konzisztens, akkor gyengén is konzisztens.
  + Egy becslés pontosan akkor konzisztens négyzetes középben, ha aszimptotikusan torzítatlan és $Var_vt (T(uX_n)) -> 0$.
]

#proof[
  Az első két állítás a @thm-conv átírása. A harmadikhoz a szórás--torzítás felbontást használjuk (@def-mse). Az $MSE_vt (T) = Var_vt (T) + b(vt)^2$ összeg pontosan akkor tart $0$‑hoz, ha mindkét nemnegatív tagja $0$‑hoz tart, azaz a becslés aszimptotikusan torzítatlan, és a szórásnégyzete $0$‑hoz tart.
]

#remark[
  $Xbar$ erősen és gyengén konzisztens a várható értékre, és ha $Var(X_1) < oo$, akkor négyzetes középben is. Az $snsq$ és az $scsq$ erősen és gyengén konzisztens a szórásnégyzetre. Az empirikus kovariancia és korreláció szintén konzisztens, ha a megfelelő momentumok végesek.
]
