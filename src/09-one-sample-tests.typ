// Lukács's theorem, one-sample u- and t-test, one- and two-sided
// tests, P-value
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Egymintás próbák <sec-one-sample>

#topic[Lukács tétele. Egymintás u- és t-próba. Egy- és kétoldali próba. P-érték.]

== Lukács tétele

A normális mintából képzett próbák elméleti alapja a következő tétel.

#theorem(name: [Lukács])[
  Legyen $X_1, dots, X_n tilde cal(N)(mu, sigma^2)$ FAE minta. Ekkor
  + $Xbar tilde cal(N)(mu, sigma^2\/n)$;
  + $n snsq \/ sigma^2 = (n-1) scsq \/ sigma^2 tilde chi^2(n-1)$;
  + $Xbar$ és $snsq$ (ezzel egyenértékűen $Xbar$ és $scsq$) függetlenek.
] <thm-lukacs>

A (3) függetlenség jellemzi a normális eloszlást, más eloszlásra nem teljesül. Ez teszi lehetővé a $t$‑statisztika felépítését, mert az átlagból képzett számláló és a varianciából képzett nevező függetlenségét a $t$‑eloszlás definíciója megköveteli.

== A próbák egységes szerkezete

A következő próbákat azonos séma szerint tárgyaljuk.

/ (M): Modell és feltevések.
/ (H): Hipotézisek.
/ (S): Próbastatisztika és $H_0$ alatti eloszlása.
/ (R): Indoklás, levezetés.
/ (D): Döntési szabály.

A kvantiliseket így jelöljük: $u_gamma = Phi^(-1)(gamma)$ a standard normális, $t_gamma (m)$ a $t(m)$, $chi^2_gamma (m)$ a $chi^2(m)$, $F_gamma (m_1, m_2)$ pedig az $F(m_1, m_2)$ eloszlás $gamma$‑kvantilise.

== Egymintás u-próba (ismert szórás)

/ (M): $X_1, dots, X_n tilde cal(N)(mu, sigma_0^2)$ FAE minta, ahol $sigma_0$ ismert és $mu$ ismeretlen.

/ (H): $H_0: mu = mu_0$, a kétoldali alternatíva $H_1: mu != mu_0$. Az egyoldali változatokat a @sec-one-sided tárgyalja.

/ (S): $ u(uX) = (Xbar - mu_0)/sigma_0 sqrt(n) simH cal(N)(0, 1). $

/ (R): Lukács (1) szerint $Xbar tilde cal(N)(mu, sigma_0^2\/n)$, így $H_0$ alatt $Xbar - mu_0$ várható értéke $0$, szórása $sigma_0\/sqrt(n)$. Ezzel osztva standard normális változót kapunk. A statisztika tehát azt méri, hány szórásnyira van a mintaátlag a feltételezett $mu_0$ értéktől.

/ (D): Elfogadjuk $H_0$‑t, ha $abs(u(ux)) < u_(1-epsilon\/2)$, különben elutasítjuk. A próba kétoldali, ezért a hibát fele-fele arányban osztjuk el a két farok között.

== Egymintás t-próba (ismeretlen szórás) <sec-t-test>

/ (M): $X_1, dots, X_n tilde cal(N)(mu, sigma^2)$ FAE minta, ahol $sigma$ ismeretlen. A próba kis mintára is alkalmazható, de a normalitást fel kell tenni.

/ (H): $H_0: mu = mu_0$, $H_1: mu != mu_0$.

/ (S): $ t(uX) = (Xbar - mu_0)/sc sqrt(n) simH t(n-1), quad quad sc = sqrt(scsq). $

/ (R): Az u-próba ismert $sigma_0$ szórásának helyére a becsült $sc$ kerül. A $t$‑eloszlás definíciója szerint a számlálóban egy $cal(N)(0, 1)$ eloszlású változó, a nevezőben egy tőle független, $sqrt(chi^2(n-1)\/(n-1))$ eloszlású változó kell. Valóban, $H_0$ alatt
  $ t(uX) = ((Xbar - mu_0) sqrt(n) \/ sigma)/sqrt(((n-1) scsq \/ sigma^2)\/(n-1)). $
  A számláló Lukács (1) miatt $cal(N)(0, 1)$ eloszlású. A gyök alatti mennyiség Lukács (2) miatt egy $chi^2(n-1)$ eloszlású változó $(n-1)$‑edrésze. A kettő Lukács (3) miatt független. A $sigma$ kiesik, ezért a statisztika az adatokból kiszámítható.

/ (D): Elfogadjuk $H_0$‑t, ha $abs(t(ux)) < t_(1-epsilon\/2) (n-1)$, különben elutasítjuk.

== Egyoldali alternatívák <sec-one-sided>

Ugyanazon (M) és (S) mellett a kritikus tartomány a próbastatisztika eloszlásának egyik farkára kerül. Az u-próbára
$ H_1: mu > mu_0 quad &"esetén elfogadunk, ha" quad u(ux) < u_(1-epsilon), \
  H_1: mu < mu_0 quad &"esetén elfogadunk, ha" quad u(ux) > -u_(1-epsilon). $
A t-próbára a szabály ugyanez, $u$ helyett $t$ statisztikával és $u_(1-epsilon)$ helyett $t_(1-epsilon) (n-1)$ kvantilissel.

== Egy- és kétoldali próba összehasonlítása

Rögzített $epsilon$ mellett az egyoldali kritikus érték kisebb, $u_(1-epsilon) < u_(1-epsilon\/2)$, mert a teljes $epsilon$ hibát egyetlen farokra tehetjük. Ezért az egyoldali próba erősebb a célzott irányba eső eltérésekre, a másik irányú eltérést viszont nem érzékeli. A kétoldali próba mindkét irányban véd, de mindkét irányban kissé gyengébb. Egyoldali próbát csak akkor használjunk, ha az alternatíva iránya tárgyi okból előre rögzített.

== P-érték

#definition(name: [P-érték])[
  A _P-érték_ annak a valószínűsége $H_0$ alatt, hogy a próbastatisztika legalább annyira szélsőséges értéket vesz fel, mint a megfigyelt $T(ux)$. Jobb oldali próbánál $p = PP_(H_0) (T >= T(ux))$, kétoldali próbánál $p = PP_(H_0) (abs(T) >= abs(T(ux)))$.
] <def-p>

A $H_0$ hipotézist pontosan akkor utasítjuk el $epsilon$ szinten, ha $p <= epsilon$. A P-érték tehát az a legkisebb szignifikanciaszint, amely mellett az adott minta még elutasításhoz vezet. Minél kisebb, annál erősebben szól az adat $H_0$ ellen. A P-érték nem annak a valószínűsége, hogy $H_0$ igaz. Kiszámításakor éppen feltesszük, hogy $H_0$ igaz, és azt mérjük, hogy ekkor mennyire szélsőséges a megfigyelt adat.
